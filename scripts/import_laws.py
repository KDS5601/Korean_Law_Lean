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
]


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
    if soup.select("div.lawcon img, #arDivArea p:not(.pty3) img"):
        raise ValueError("Check for text in images before importing")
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
