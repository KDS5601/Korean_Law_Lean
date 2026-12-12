"""Convert pinned National Law Information Center editions to Lean data.

Run from any directory with Python 3.10+, beautifulsoup4 and lxml.
The optional directory holds unmodified lsInfoR HTML responses by lsiSeq.
"""
import argparse
import json
from pathlib import Path
import re
import urllib.request

from bs4 import BeautifulSoup

ROOT = Path(__file__).resolve().parents[1] / "KoreanLaw" / "Source"
# module, title, lsiSeq, efYd, final main number, entries, deleted entries, addenda
EDITIONS = [
    ("Constitution", "대한민국헌법", 61603, "19880225", 130, 130, 0, 1),
    ("Civil", "민법", 284415, "20260317", 1118, 1193, 77, 37),
    ("Criminal", "형법", 290185, "20261002", 372, 402, 7, 30),
    ("Commercial", "상법", 273629, "20260910", 935, 1186, 41, 33),
    ("CivilProcedure", "민사소송법", 290113, "20261002", 502, 523, 0, 24),
    ("CriminalProcedure", "형사소송법", 290189, "20261002", 494, 617, 13, 47),
    ("Administrative", "행정기본법", 269955, "20260319", 40, 41, 0, 4),
    ("October27", "10ㆍ27법난 피해자의 명예회복 등에 관한 법률", 253527, "20230808", 7, 8, 1, 7),
    ("Itaewon", "10ㆍ29이태원참사 피해자 권리보장과 진상규명 및 재발방지를 위한 특별법", 289579, "20260915", 80, 84, 0, 4),
    ("Report112", "112신고의 운영 및 처리에 관한 법률", 257787, "20240703", 18, 18, 0, 1),
    ("Rescue119", "119구조ㆍ구급에 관한 법률", 266637, "20250604", 30, 43, 0, 14),
    ("Emergency119", "119긴급신고의 관리 및 운영에 관한 법률", 257743, "20240703", 27, 27, 0, 1),
    ("FlightDecember29", "12ㆍ29여객기참사 피해구제 및 지원 등을 위한 특별법", 285359, "20260708", 39, 40, 0, 3),
    ("Veterans1959", "1959년 12월 31일 이전에 퇴직한 군인의 퇴직급여금지급에 관한 특별법", 283697, "20260528", 17, 17, 0, 6),
    ("Dismissal1980", "1980년해직공무원의보상등에관한특별조치법", 3274, "19890329", 6, 6, 0, 1),
    ("SoloEnterprise", "1인 창조기업 육성에 관한 법률", 281977, "20260331", 23, 24, 0, 9),
    ("PyeongChang2018", "2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법", 265869, "20241022", 92, 99, 0, 38),
    ("AdministrativeProcedure", "행정절차법", 239291, "20230324", 56, 70, 0, 15),
    ("AdministrativeAppeals", "행정심판법", 249041, "20230321", 61, 65, 0, 8),
    ("AdministrativeLitigation", "행정소송법", 285913, "20260512", 46, 46, 1, 11),
    ("AdministrativeInvestigation", "행정조사기본법", 285391, "20261208", 29, 29, 0, 7),
    ("PublicOrder", "질서위반행위규제법", 290635, "20261002", 57, 61, 0, 9),
    ("CivilExecution", "민사집행법", 268837, "20260201", 312, 313, 1, 14),
    ("NonContentious", "비송사건절차법", 290717, "20261002", 251, 288, 131, 25),
    ("CourtOrganization", "법원조직법", 290233, "20261002", 82, 132, 2, 51),
    ("NationalTaxes", "국세기본법", 289999, "20261002", 90, 142, 11, 76),
    ("LocalTaxes", "지방세기본법", 290139, "20261002", 154, 165, 0, 21),
]

# Rows 245 and 246 in two images, retained in their historical wording.
TABLES = {
    "8435303": (
        "245 | 「2018 평창 동계올림픽대회 및 장애인동계올림픽대회 지원 등에 관한 특별법」 제32조 | 대회관련시설 설치ㆍ이용지역",
        "246 | 「2018 평창 동계올림픽대회 및 장애인동계올림픽대회 지원 등에 관한 특별법」 제45조 | 2018 평창동계올림픽 특별구역",
    ),
    "24738852": (
        "245 | 「2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법」 제32조 | 대회관련시설 설치ㆍ이용지역",
        "246 | 「2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법」 제45조 | 2018 평창동계올림픽 특별구역",
    ),
}


def quoted(text):
    return json.dumps(text, ensure_ascii=False)


def lines(node):
    # Keep paragraph and line boundaries, including amendment notes.
    for br in node.select("br"):
        br.replace_with("\n")
    return "\n".join(line for p in node.select("p") for part in p.text.split("\n")
                     if (line := " ".join(part.split())))


def split_article(body, text):
    """Use the source layout, not punctuation inside a legal sentence."""
    heading = " ".join(body.select_one("label").text.split())
    result, rendered = [], []
    for tag in body.select("p"):
        part = "\n".join(s for line in tag.text.split("\n") if (s := " ".join(line.split())))
        if not part:
            continue
        style, = tag["class"]
        if style == "pty1_p4":
            part = part.removeprefix(heading).strip()
            kind = ".paragraph 1" if part.startswith("①") else ".body"
        elif style == "pty1_de2_1":
            if not "②" <= part[0] <= "⑳":
                raise ValueError(f"Check paragraph: {part}")
            kind = f".paragraph {ord(part[0]) - ord('①') + 1}"
        elif style == "pty1_de2h":
            number, sub = re.match(r"^(\d+)(?:의(\d+))?\.", part).groups()
            kind = f".item ⟨{number}, {sub or 0}⟩"
        elif style == "pty1_de3":
            kind = ".subitem " + quoted(re.match(r"^([가-힣])\.", part)[1])
        elif style == "pty1_de4_1":
            kind = ".detail " + re.match(r"^(\d+)\)", part)[1]
        elif style == "pty1_de2":
            kind = ".note"
        else:
            raise ValueError(f"Unknown style {style}")
        result.append(f"    ⟨{kind}, {quoted(part)}⟩")
        rendered.append(part)
    if not result or heading + " " + "\n".join(rendered) != text:
        raise ValueError(f"Lost text: {text[:100]}")
    return quoted(heading) + ", #[\n" + ",\n".join(result) + "]"


def convert(html, module, title, seq, effective, last, count, deleted_count, supplements):
    soup = BeautifulSoup(html, "lxml")
    for key, expected in [("lsNm", title), ("lsiSeq", str(seq)), ("efYd", effective)]:
        if soup.select_one("#" + key)["value"] != expected:
            raise ValueError(f"{title} {key} mismatch")
    for image in soup.select("div.lawcon img, #arDivArea p:not(.pty3) img"):
        if image.get("alt") == "위임행정규칙" and image.find_parent("div", class_="btn_rule"):
            continue
        key = image["src"].split("flSeq=")[-1]
        alt = image.get("alt", "")
        if alt.startswith("@@LATEX@@"):
            # Preserve the official accessible formula and the definitions of its variables.
            formula, end, definitions = alt.removeprefix("@@LATEX@@").partition("@@/LATEX@@")
            if not end or not formula:
                raise ValueError(f"Incomplete formula in {key}")
            image.replace_with("\n" + formula + definitions + "\n")
            continue
        if key not in TABLES:
            raise ValueError(f"Check for text in {image['src']}")
        image.replace_with("\n".join(TABLES[key]))
    description = " ".join(soup.select_one("#conTop .ct_sub").text.split())
    articles, preamble, headings = [], [], {}
    numbers, deleted = [], 0
    levels = "편장절관항목"
    for group in soup.select("#conScroll > div.pgroup"):
        heading = group.select_one("p.gtit")
        if heading:
            label = " ".join(heading.text.split())
            level = levels.index(re.match(r"제\d+(.)", label)[1])
            headings = {k: v for k, v in headings.items() if k < level}
            headings[level] = label
            continue
        body = group.select_one("div.lawcon")
        box = body.select_one("input[name=joNoList]")
        text = lines(body)
        if not box or box["value"].startswith("0:"):
            if module != "Constitution" or articles:
                raise ValueError(f"Unnumbered provision: {text[:50]}")
            preamble.append(text)
            continue
        n, sub = map(int, box["value"].split(":")[:2])
        number = f"제{n}조" + (f"의{sub}" if sub else "")
        if not text.startswith(number) or len(text) <= len(number):
            raise ValueError(f"Check {number}: {text[:50]}")
        numbers.append((n, sub))
        removed = bool(body.select_one('input[id^="delJo"]'))
        if removed != text[len(number):].strip().startswith("삭제"):
            raise ValueError(f"Check deletion marker: {text[:50]}")
        deleted += removed
        path = " / ".join(headings.values())
        content = split_article(body, text)
        articles.append(f"  ⟨⟨{n}, {sub}⟩, {str(removed).lower()}, {quoted(path)}, {content}⟩")
    addenda = [lines(group) for group in soup.select("#arDivArea > div.pgroup")]
    if numbers != sorted(set(numbers)) or [n for n, sub in numbers if not sub] != list(range(1, last + 1)):
        raise ValueError(f"{title}: missing, duplicate or unsorted article")
    if (len(articles), deleted, len(addenda)) != (count, deleted_count, supplements):
        raise ValueError(f"{title}: got {len(articles)}, {deleted}, {len(addenda)}")
    if module == "Constitution" and len(preamble) != 3:
        raise ValueError("Check preamble")

    code = module[0].lower() + module[1:]
    out = ["import KoreanLaw.Source.Types", "",
           "-- 국가법령정보센터 시행본에서 scripts/import_laws.py로 생성한 자료입니다.",
           f"namespace KoreanLaw.Source.{module}", ""]
    # Bounded literals also keep Lean's generated functions small.
    chunks = []
    for i in range(0, len(articles), 32):
        name = f"part{len(chunks)}"
        chunks.append(name)
        out += [f"private def {name} : Array Article := #[",
                ",\n".join(articles[i:i + 32]), "]", ""]
    out += ["def edition : Edition where", f"  code := .{code}", f"  seq := {seq}",
            f"  effective := {quoted(effective)}", f"  description := {quoted(description)}",
            "  preamble := " + quoted("\n".join(preamble)),
            "  articles := " + " ++ ".join(chunks),
            "  addenda := #[", ",\n".join("    " + quoted(x) for x in addenda),
            "  ]", "", f"end KoreanLaw.Source.{module}", ""]
    return "\n".join(out)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--html-dir", type=Path, help="read <lsiSeq>.html files offline")
    parser.add_argument("--check", action="store_true", help="fail on any difference without writing")
    args = parser.parse_args()
    for spec in EDITIONS:
        module, title, seq, effective, *_ = spec
        if args.html_dir:
            html = (args.html_dir / f"{seq}.html").read_text(encoding="utf-8")
        else:
            url = (f"https://www.law.go.kr/LSW/lsInfoR.do?lsiSeq={seq}&efYd={effective}"
                   "&chrClsCd=010202&urlMode=lsInfoP")
            with urllib.request.urlopen(url, timeout=60) as response:
                html = response.read().decode("utf-8")
        source = convert(html, *spec)
        path = ROOT / f"{module}.lean"
        if args.check:
            if path.read_text(encoding="utf-8") != source:
                raise SystemExit(f"{path} differs")
        else:
            path.write_text(source, encoding="utf-8")
        print(title, seq, effective, path.name)


if __name__ == "__main__":
    main()
