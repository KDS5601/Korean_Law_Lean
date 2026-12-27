"""Rebuild the marked portions of law modules from the imported Lean source.

Each definition describes only a local condition. The enclosing duty, alternatives,
exceptions and commencement provisions remain in the source for separate review.
"""
import argparse
from collections import Counter
import json
from pathlib import Path
import re

import declarations

ROOT = Path(__file__).resolve().parents[1] / "KoreanLaw"
MARK = "-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다."
ARTICLE = re.compile(r'^  ⟨⟨(\d+), (\d+)⟩, (true|false), (".*?"), (".*"), #\[$')
LINE = re.compile(r'^    ⟨\.(.+?), (".*")⟩(?:\]⟩)?,?$')
# Preserve the defined term on the extracted condition, including numbered items.
DEFINITION = re.compile(r'^(?:[①-⑳㉑-㉟㊱-㊿]|[0-9]+(?:의[0-9]+)?\.)?\s*(?:이 법에서 )?'
                        r'("[^"]+"(?: 또는 "[^"]+")?)(?:이?란|이?라 함은|은|는) ')
UNIT = {
    "세": "age", "명": "people", "인": "people", "일": "days", "주": "weeks",
    "개월": "months", "년": "years", "시간": "hours", "분": "minutes",
    "회": "times", "건": "cases", "개월간": "months", "배": "multiple",
}
OP = {"이하": "≤", "이내": "≤", "미만": "<", "이상": "≥", "초과": ">"}
# Exclude dates, article references, fractions and tails of compound quantities.
NUM = r"(?<![\d.,제의억만천백십])([1-9]\d*)\s*"
UNITS = "(" + "|".join(UNIT) + ")"
BOUND = re.compile(NUM + UNITS + r"\s*(이하|이내|미만|이상|초과)")
MONEY = re.compile(NUM + r"(천만|백만|십만|만|천|백|억)?\s*원\s*(이하|이내|미만|이상|초과)")
SCALE = {"억": 100000000, "천만": 10000000, "백만": 1000000, "십만": 100000,
         "만": 10000, "천": 1000, "백": 100, None: 1}
SHARE = re.compile(r"(?<![\d.,])(\d+)분의\s*(\d+)\s*(이하|이내|미만|이상|초과)")
CYCLE = re.compile(NUM + r"(년|개월|일)마다")
BOTH_MAJORITY = re.compile(r"재적\s*위원\s*과반수의?\s*출석.*?출석\s*위원\s*과반수의?\s*찬성")
EITHER = re.compile(r"다음 각 호(?:의)? (?:어느 하나|하나에|중 (?:어느 )?하나)")
ALL = re.compile(r"다음 각 호의 (?:요건|기준|조건)(?:을|에) 모두|"
                 r"다음 각 호의 (?:내용|사항)(?:이 포함되어야|을 포함하여야)")
REQUEST = re.compile(r"(?:요청|요구)을?\s*받은[^.]*?(정당한 사유|특별한 사유|특별한 사정)"
                     r"(?:가|이) 없(?:으면|는 한) (?:이에 |그 (?:요청|요구)에 )?(?:따라|응하여|협조하여)야 한다")


def articles(source):
    """Read the typed lines emitted by import_laws.render_edition, before the addenda."""
    number = None
    for line in source.splitlines():
        if line == "  addenda := #[":
            break
        if a := ARTICLE.fullmatch(line):
            main, sub, deleted, _, heading = a.groups()
            number = "제" + main + "조" + ("의" + sub if sub != "0" else "")
            if main == "0" and sub == "0":
                number = "본문"
            stem = main + ("s" + sub if sub != "0" else "")
            label = json.loads(heading).removeprefix(number).strip().strip("()") or number
            parts = []
        elif line.startswith("    ⟨."):
            match = LINE.fullmatch(line)
            if not match or not number:
                raise ValueError(line[:80])
            kind, raw = match.groups()
            if kind == "body" or kind.startswith("paragraph "):
                p = kind.split()[-1] if kind != "body" else ""
                parts.append((p, []))
            if parts and kind != "note":
                parts[-1][1].append((kind, json.loads(raw)))
            if line.endswith(("]⟩", "]⟩,")):
                if deleted == "false":
                    for p, lines in parts:
                        ref = number + ("제" + p + "항" if p else "")
                        yield ref, stem + ("p" + p if p else ""), label, lines
                number = None
        elif line.startswith("  ⟨⟨"):
            raise ValueError(line[:80])
    if number:
        raise ValueError(number)


def local_rules(label, text):
    # Look for an explicit lower and upper bound on the same unit.
    bounds = list(BOUND.finditer(text))
    for i, m in enumerate(bounds):
        n, unit, op = m.groups()
        if re.search(r"\d+\s*(?:년|개월|시간|분의|\.)\s*$", text[:m.start()]):
            continue
        if i and paired(bounds[i-1], m, text):
            continue
        var = UNIT[unit]
        expr, phrase = f"{var} {OP[op]} {n}", m[0]
        if i + 1 < len(bounds) and paired(m, bounds[i+1], text):
            upper = bounds[i+1]
            expr += f" ∧ {var} {OP[upper[3]]} {upper[1]}"
            phrase = text[m.start():upper.end()]
        yield "bound", f"‘{phrase}’", f"({var} : Nat)", expr
    for m in MONEY.finditer(text):
        if re.search(r"[\d억만천백십,.]\s*$", text[:m.start()]):
            continue
        value = int(m[1]) * SCALE[m[2]]
        yield "amount", f"‘{m[0]}’(원 단위)", "(won : Nat)", f"won {OP[m[3]]} {value}"
    for m in SHARE.finditer(text):
        if int(m[1]) > 0 and int(m[2]) > 0:
            yield "ratio", f"‘{m[0]}’", "(part base : Nat)", (
                f"0 < base ∧ {m[1]} * part {OP[m[3]]} {m[2]} * base")
    for m in CYCLE.finditer(text):
        yield "cycle", f"‘{m[0]}’", f"({UNIT[m[2]]} : Nat)", f"{UNIT[m[2]]} = {m[1]}"
    if "매년" in text:
        yield "annual", "‘매년’의 주기", "(years : Nat)", "years = 1"
    if BOTH_MAJORITY.search(text):
        yield "passes", "재적위원 과반수 출석과 출석위원 과반수 찬성", "(v : Vote)", (
            "v.valid ∧ majority v.present v.total ∧ majority v.yes v.present")
    if m := REQUEST.search(text):
        yield "cooperation", m[1] + "가 없는 경우의 요청 이행" if m[1].endswith("유") else (
            m[1] + "이 없는 경우의 요청 이행"), "(requested excused complied : Prop)", (
            "requested ∧ ¬excused → complied")
    if "상당한 주의와 감독을 게을리하지 아니한 경우" in text and "양벌" in label:
        yield "dueCare", "위반 방지를 위한 상당한 주의ㆍ감독의 예외", (
            "(diligentCare diligentSupervision : Prop)"), "diligentCare ∧ diligentSupervision"
    if re.search(r"다른 법률에 특별한 규정이 있는 경우를 제외하고는 이 법에 따른다", text):
        yield "application", "다른 법률의 특별 규정이 없는 경우", (
            "(withinScope specialRule applies : Prop)"), "withinScope ∧ ¬specialRule → applies"


def paired(left, right, text):
    return (left[2] == right[2] and left[3] in ("이상", "초과") and
            right[3] in ("이하", "미만", "이내") and not text[left.end():right.start()].strip())


def condition_label(label, text):
    if label in ("정의", "정의 등", "용어의 정의", "용어의 뜻"):
        if m := DEFINITION.match(text.replace("“", '"').replace("”", '"')):
            terms = " 또는 ".join(f"‘{word}’" for word in re.findall(r'"([^"]+)"', m[1]))
            return terms + "의 정의"
    return label


def blocks(source):
    for ref, stem, label, lines in articles(source):
        title = f"{ref}. {label} 중"
        head = lines[0][1].split("다만,", 1)[0]
        items = []
        for kind, text in lines:
            if kind.startswith("item ") and not re.match(r"^\d+(?:의\d+)?\.\s*삭제", text):
                n, sub = re.findall(r"\d+", kind)
                items.append("item" + n + ("s" + sub if sub != "0" else ""))
        if 2 <= len(items) <= 24 and (EITHER.search(head) or ALL.search(head)):
            any_of = bool(EITHER.search(head))
            op, name, desc = (" ∨ ", "anyItem", "어느 하나") if any_of else (" ∧ ", "allItems", "모두")
            yield (f"/-- {title} 각 호의 결합({desc}). -/\n"
                   f"abbrev {name}{stem} ({' '.join(items)} : Prop) : Prop :=\n  {op.join(items)}")
        counts = Counter()
        for kind, text in lines:
            if kind.startswith(("detail", "subitem")):
                continue
            if kind.startswith("item "):
                n, sub = re.findall(r"\d+", kind)
                key = stem + "i" + n + ("s" + sub if sub != "0" else "")
                item_label = "제" + n + "호" + ("의" + sub if sub != "0" else "")
            else:
                key, item_label = stem, ""
            title = f"{ref}{item_label}. {condition_label(label, text)} 중"
            for category, desc, args, expr in local_rules(label, text):
                name = category + key
                counts[name] += 1
                if counts[name] > 1:
                    name += "n" + str(counts[name])
                yield f"/-- {title} {desc}. -/\nabbrev {name} {args} : Prop :=\n  {expr}"


def refresh(module, old, source):
    old = declarations.refresh(module, old, articles(source))
    if MARK not in old:
        return old
    manual, marker, _ = old.partition(MARK)
    rules = list(blocks(source))
    if not marker or not rules:
        raise ValueError(f"check the extraction boundary and rules for {module}")
    return manual + "\n\n".join([MARK, *rules, f"end KoreanLaw.{module}"]) + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="replace marked sections after reviewing sources")
    args = parser.parse_args()
    changed = []
    checked = partial = 0
    for src in sorted((ROOT / "Source").glob("*.lean")):
        if src.name == "Types.lean":
            continue
        path = ROOT / src.name
        old = path.read_text(encoding="utf-8")
        partial += MARK in old
        source = src.read_text(encoding="utf-8")
        generated = refresh(path.stem, old, source)
        checked += 1
        if generated != old:
            changed.append(path.stem)
            if args.write:
                path.write_text(generated, encoding="utf-8")
    print(f"{checked}개 법령의 선언 및 {partial}개 법률의 부분 조건 검사, {len(changed)}개 차이", *changed)
    if changed and not args.write:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
