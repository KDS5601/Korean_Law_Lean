"""Build a standalone reader using the actual Lean values and declaration sources."""
import base64
import gzip
import json
from pathlib import Path
import re
import subprocess
import unicodedata

ROOT = Path(__file__).resolve().parents[1]
WEB = ROOT / "web"
DIST = ROOT / "dist"
DOC = re.compile(r"^/-- (제\d+조(?:의\d+)?|본문)[\s\S]*?-/(?P<body>[\s\S]*?)(?=^/-- |^-- 법정 용어와 설치기관 선언 끝|^end |\Z)", re.M)


def attach_definitions(law):
    module = next(name for name, title in TITLES.items() if title == law["name"])
    text = (ROOT / "KoreanLaw" / f"{module}.lean").read_text(encoding="utf-8")
    law["module"] = module
    articles = {a["num"]: a for a in law["articles"]}
    for block in DOC.finditer(text):
        a = articles[block[1]]
        if a["deleted"] or not block["body"].strip():
            raise ValueError((module, block[1]))
        a.setdefault("line", text.count("\n", 0, block.start()) + 1)
        if re.match(r"def «(?:정의|설치)»\.", block["body"].strip()):
            a["declarationCount"] = a.get("declarationCount", 0) + 1
        elif "declarationCount" in a and "logicLine" not in a:
            a["logicLine"] = a["code"].count("\n") + 3
        a["code"] = (a.get("code", "") + "\n\n" + block[0]).strip()
    # Structural parsing can find a definition even when its declaration was omitted.
    terms = {(a["num"], d["ref"], d["name"]) for a in articles.values()
             for c in a["clauses"] for d in c.get("declarations", []) if d["kind"] == "용어 정의"}
    for a in articles.values():
        if a.get("allParagraphsDeleted"):
            if a["deleted"] or a["clauses"] or a.get("code"):
                raise ValueError((module, a["num"], "rules for deleted paragraphs"))
        elif not a["deleted"] and not a["clauses"]:
            if len(a["lines"]) != 1 or "로 이동 <" not in a["lines"][0] or a.get("code"):
                raise ValueError((module, a["num"], "unexplained empty article"))
            a["relocated"] = True
        declarations = [d for c in a["clauses"] for d in c.get("declarations", [])]
        if (len(declarations) != a.get("declarationCount", 0) or
                any(f'⟨"{d["name"]}", "{d["ref"]}"' not in a["code"] for d in declarations)):
            raise ValueError((module, a["num"], "Lean declaration mismatch"))
        for c in a["clauses"]:
            for ref in c.get("refs", []):
                if ref["kind"] == "정의" and (ref["num"], ref["label"], ref["word"]) not in terms:
                    raise ValueError((module, a["num"], "Missing Lean term declaration", ref))
                target = articles[ref["num"]]
                if (target["deleted"] or not 0 <= ref["i"] < len(target["lines"])
                        or not ref["label"].startswith(ref["num"])):
                    raise ValueError((module, a["num"], ref))
            original = a["lines"][c["i"]]
            if (c["n"] and unicodedata.numeric(original[0], 0) != c["n"]) or not c["effect"]:
                raise ValueError((module, a["num"], c))
            if mapping := c.get("mapping"):
                ref = a["num"] + (f'제{c["n"]}항' if c["n"] else "")
                name = re.escape(mapping["definition"])
                match = re.search(rf"^(?:def|abbrev) {name}(?=\s|:)", text, re.M)
                rows = mapping["sentences"]
                if (not match or not any(b[0].startswith(f"/-- {ref}.") and
                        b.start() <= match.start() < b.end() for b in DOC.finditer(text))
                        or "sentence" in c["unsplit"] or len(rows) < 2
                        or any(not s["propositions"] for s in rows)
                        or " ".join(s["text"] for s in rows) != c["effect"]):
                    raise ValueError((module, ref, "Lean sentence mapping mismatch"))
                mapping["line"] = text.count("\n", 0, match.start()) + 1
            if c["effect"] == original:
                del c["effect"]


core = (ROOT / "KoreanLaw/Core.lean").read_text(encoding="utf-8")
TITLES = {key[0].upper() + key[1:]: value for key, value in
          re.findall(r'^  \| \.(\w+) => "(.+)"$', core, re.M)}
groups = json.loads(Path(__file__).with_name("editions.json").read_text(encoding="utf-8"))
catalog = {row[0]: (group, row) for group, rows in groups.items() for row in rows}
if len(catalog) != sum(map(len, groups.values())) or set(catalog) != set(TITLES):
    raise ValueError("Check editions.json and Code.title")
export = subprocess.check_output(["lake", "exe", "exportReader"], cwd=ROOT, encoding="utf-8")
laws = [json.loads(line) for line in export.splitlines()]
report = laws.pop()
for law in laws:
    attach_definitions(law)
    group, row = catalog[law["module"]]
    law["group"] = group
    forms = {"대통령령": {"대통령령"}, "총리령·부령": {"총리령", "부령"}}
    expected = {"헌법"} if law["module"] == "Constitution" else forms.get(group, {"법률"})
    if (law["instrument"] not in expected or
            (group in forms) != (law["governingAct"] is not None)):
        raise ValueError((law["name"], "법령 형식·모법 확인 필요"))
    actual = [law["name"], law["seq"], law["date"], len(law["articles"]),
              sum(a["deleted"] for a in law["articles"]), len(law["addenda"])]
    if actual != row[1:4] + row[5:8]:
        raise ValueError(f'{law["module"]}: check edition, article or addendum counts')
if len(laws) != len(TITLES) or len({law["module"] for law in laws}) != len(laws):
    raise ValueError("Check Code.all")
articles = [a for law in laws for a in law["articles"]]
if report["articles"] != sum(not a["deleted"] for a in articles) or not report["definitions"]:
    raise ValueError("Incomplete Lean consistency scan")
by_seq = {law["seq"]: law for law in laws}
for law in laws:
    if law["governingAct"] is not None and by_seq[law["governingAct"]]["instrument"] != "법률":
        raise ValueError((law["name"], "모법 연결 확인 필요"))
locations = {(law["seq"], a["num"]): a for law in laws for a in law["articles"] if not a["deleted"]}


def check_ref(ref):
    if not ref:
        return
    loc = (ref["seq"], ref["num"])
    if loc not in locations or (ref["paragraph"] and
            not any(c["n"] == ref["paragraph"] for c in locations[loc]["clauses"])):
        raise ValueError(("Unresolved Lean location", ref))


def check_step(step):
    for ref in step["refs"]:
        check_ref(ref)
    if "yes" in step:
        check_step(step["yes"])
        check_step(step["no"])


for guide in report["guides"]:
    check_step(guide["start"])
for effect in report["effects"]:
    check_ref(effect["basis"])
for entry in report["priorities"]:
    check_ref(entry["source"])
    check_ref(entry["target"])
for finding in report["findings"]:
    check_ref(finding["first"])
    check_ref(finding["second"])
# Use the catalog's display order without relying on fixed index ranges in Code.all.
by_module = {law["module"]: law for law in laws}


# Compress in small batches so a single offline page fits on GitHub Pages.
# Each line decodes independently. The browser need not retain the full JSON string.
def pack(rows):
    raw = json.dumps(rows, ensure_ascii=False, separators=(",", ":")).encode("utf-8")
    return base64.b64encode(gzip.compress(raw, compresslevel=6, mtime=0)).decode("ascii")


ordered = [by_module[m] for m in catalog]
payload = "\n".join(pack(ordered[i:i + 16]) for i in range(0, len(ordered), 16))
diagnostics = json.dumps(report, ensure_ascii=False, separators=(",", ":")).replace("<", r"\u003c")
page = (WEB / "index.html").read_text(encoding="utf-8")
for token, file in [("/*STYLE*/", "style.css"), ("/*APP*/", "app.js")]:
    page = page.replace(token, (WEB / file).read_text(encoding="utf-8"))
DIST.mkdir(exist_ok=True)
(DIST / "index.html").write_text(page.replace("/*REPORT*/", diagnostics).replace("/*DATA*/", payload),
                                encoding="utf-8")
print(len(laws), "법령", len(articles), "조문", sum("code" in a for a in articles), "개별 정의 수록 조문")
