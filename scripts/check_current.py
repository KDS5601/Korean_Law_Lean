"""Compare the pins with the National Law Information Center's in-force editions.

--update converts changed editions to official HTML pins. Review changes to the
source, effective dates, addenda and hand-written definitions before committing.
"""
import argparse
import json
from pathlib import Path
import re
import time
from urllib.error import URLError
from urllib.parse import quote
from urllib.request import urlopen

from bs4 import BeautifulSoup

import import_laws as laws
import translate_rules

LIST_URL = ("https://www.law.go.kr/LSW/lsSc.do?menuId=1&subMenuId=15&tabMenuId=81"
            "&lsCls=AA1&efCheck=N&outmax=2000&pg=")
CONSTITUTION = "대한민국헌법"


def read(url, directory, filename):
    if directory:
        return (directory / filename).read_text(encoding="utf-8")
    for attempt in range(4):
        try:
            with urlopen(url, timeout=60) as response:
                return response.read().decode("utf-8")
        except (URLError, TimeoutError):
            if attempt == 3:
                raise
            time.sleep(2 ** (attempt + 1))


# 센터의 분류에 따라 현행 법률과 각 명령을 따로 대조한다.
REGULATIONS = {"대통령령": "AB1", "총리령·부령": "AC1"}


def current_list(directory=None, group="AA1"):
    base = LIST_URL.replace("lsCls=AA1", "lsCls=" + group)
    # The AA1 list contains statutes only. efCheck=N excludes scheduled editions.
    result = {}
    page = 1
    while True:
        name = "lsCurrent.html" if page == 1 else f"lsCurrent-{page}.html"
        if group != "AA1":
            name = group + ("" if page == 1 else f"-{page}") + ".html"
        soup = BeautifulSoup(read(base + str(page), directory, name), "lxml")
        cls = soup.select_one("#frm_lsCls")
        if cls and cls["value"] != group:
            raise ValueError(f"{group} 법령 구분 확인 필요")
        if soup.select_one("#frm_efCheck")["value"] != "N":
            raise ValueError("시행 예정 법령 포함 여부를 확인하세요.")
        total = int(soup.select_one("#totCnt span").get_text(strip=True).replace(",", ""))
        rows = soup.select(".listTable td.tit a")
        if not rows:
            raise ValueError("현행 법률 목록이 비어 있습니다.")
        for row in rows:
            title = row.get_text(strip=True)
            seq, _, _, date, active, *_ = re.findall(r"'([^']*)'", row["onclick"])
            if active != "Y" or title in result or not re.fullmatch(r"\d{8}", date):
                raise ValueError(f"{title} 시행일 또는 중복 확인 필요")
            result[title] = (int(seq), date)
        if len(result) >= total:
            break
        page += 1
    if len(result) != total:
        raise ValueError("현행 법률 수와 목록이 일치하지 않습니다.")
    return result


def current_editions(directory=None):
    result = current_list(directory)
    url = "https://www.law.go.kr/" + quote("법령/" + CONSTITUTION)
    constitution = BeautifulSoup(read(url, directory, "constitution.html"), "lxml")
    if constitution.select_one("#lsNm")["value"] != CONSTITUTION:
        raise ValueError("헌법 시행본 확인 필요")
    result[CONSTITUTION] = (int(constitution.select_one("#lsiSeq")["value"]),
                            constitution.select_one("#frm_efYd")["value"])
    return result


def replacement(module, title, seq, date, directory):
    url = (f"https://www.law.go.kr/LSW/lsInfoR.do?lsiSeq={seq}&efYd={date}"
           "&chrClsCd=010202&urlMode=lsInfoP")
    raw = read(url, directory, f"{seq}.html")
    soup = BeautifulSoup(raw, "lxml")
    bodies = soup.select("#conScroll > div.pgroup div.lawcon input[name=joNoList]")
    entries = [b["value"] for b in bodies if not b["value"].startswith("0:")]
    # 조 번호가 없는 단일 본문은 마지막 조 번호 0, 본문 1건으로 기록한다.
    if not entries and len(soup.select("#conScroll > div.pgroup div.lawcon")) != 1:
        raise ValueError(f"{title} 본문 확인 필요")
    spec = [module, title, seq, date, int(entries[-1].split(":")[0]) if entries else 0, len(entries) or 1,
            sum(laws.marked_deleted(body) for body in soup.select("#conScroll > div.pgroup div.lawcon")),
            len(soup.select("#arDivArea > div.pgroup"))]
    # convert also checks title, ID, date, article sequence and unsupported images.
    return spec + ["html"], laws.convert(raw, *spec)


def save_catalog(groups):
    sections = []
    for group, rows in groups.items():
        data = ",\n".join("    " + json.dumps(row, ensure_ascii=False) for row in rows)
        sections.append(f'  "{group}": [\n{data}\n  ]')
    return "{\n" + ",\n".join(sections) + "\n}\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--html-dir", type=Path, help="offline list, constitution and changed editions")
    parser.add_argument("--update", action="store_true", help="refresh local pins, sources and marked rules")
    args = parser.parse_args()
    current = current_editions(args.html_dir)
    groups = json.loads(laws.CATALOG.read_text(encoding="utf-8"))
    changes = []
    registered = {row[1] for group, rows in groups.items() if group not in REGULATIONS for row in rows}
    missing = current.keys() - registered - {CONSTITUTION}
    print(f"현행 법률 {len(current)-1:,}개, 미수록 {len(missing):,}개")
    for group, rows in groups.items():
        listing = current
        if group in REGULATIONS:
            listing = current_list(args.html_dir, REGULATIONS[group])
            print(f"현행 {group} {len(listing):,}개 중 수록 {len(rows):,}개")
        for row in rows:
            module, title, seq, date, *_ = row
            if title not in listing:
                raise ValueError(f"{title} 현행 목록에 없음. 제명 변경 또는 폐지 여부 확인 필요")
            new_seq, new_date = listing[title]
            if (seq, date) != (new_seq, new_date):
                print(f"{title} {seq}/{date} → {new_seq}/{new_date}")
                if new_date < date:
                    raise ValueError(f"{title} 시행일이 이전으로 이동합니다. 목록을 확인하세요.")
                changes.append((row, new_seq, new_date))
    if not changes:
        print("시행본 번호 및 시행일 일치")
        return
    if not args.update:
        raise SystemExit(f"{len(changes)}개 법령의 시행본 변경. --update로 원문을 갱신할 수 있습니다.")

    # Validate every replacement before writing any of them.
    files = {}
    for row, seq, date in changes:
        module, title = row[:2]
        spec, source = replacement(module, title, seq, date, args.html_dir)
        row[:] = spec
        files[laws.ROOT / f"{module}.lean"] = source
        path = laws.ROOT.parent / f"{module}.lean"
        old = path.read_text(encoding="utf-8")
        files[path] = translate_rules.refresh(module, old, source)
    files[laws.CATALOG] = save_catalog(groups)
    for path, text in files.items():
        path.write_text(text, encoding="utf-8")
    print("원문과 시행본을 갱신했습니다. 부칙, 수동 정의와 README의 수록 범위를 검토하세요.")


if __name__ == "__main__":
    main()
