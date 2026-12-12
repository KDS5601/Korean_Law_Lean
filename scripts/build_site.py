"""Build a standalone reader using the actual Lean values and declaration sources."""
import json
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]
WEB = ROOT / "web"
DIST = ROOT / "dist"
DOC = re.compile(r"^/-- (제\d+조(?:의\d+)?)[\s\S]*?-/(?P<body>[\s\S]*?)(?=^/-- |^end |\Z)", re.M)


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
        a["code"] = (a.get("code", "") + "\n\n" + block[0]).strip()
    for a in articles.values():
        for c in a["clauses"]:
            original = a["lines"][c["i"]]
            if (c["n"] and ord(original[0]) - ord("①") + 1 != c["n"]) or not c["effect"]:
                raise ValueError((module, a["num"], c))
            if c["effect"] == original:
                del c["effect"]


core = (ROOT / "KoreanLaw/Core.lean").read_text(encoding="utf-8")
TITLES = {key[0].upper() + key[1:]: value for key, value in
          re.findall(r'^  \| \.(\w+) => "(.+)"$', core, re.M)}
subprocess.run(["lake", "build", "KoreanLaw.Checked"], cwd=ROOT, check=True)
export = subprocess.check_output(["lake", "env", "lean", "--run", "scripts/Export.lean"],
                                 cwd=ROOT, encoding="utf-8")
laws = [json.loads(line) for line in export.splitlines()]
report = laws.pop()
for law in laws:
    attach_definitions(law)
if len(laws) != len(TITLES):
    raise ValueError("Check Code.all")
articles = [a for law in laws for a in law["articles"]]
if report["articles"] != sum(not a["deleted"] for a in articles) or not report["definitions"]:
    raise ValueError("Incomplete Lean consistency scan")
refs = {(law["seq"], a["num"]) for law in laws for a in law["articles"] if not a["deleted"]}
for finding in report["findings"]:
    for ref in [finding["first"], finding["second"]]:
        if ref and (ref["seq"], ref["num"]) not in refs:
            raise ValueError("Unresolved Lean consistency report location")
payload = json.dumps(laws, ensure_ascii=False, separators=(",", ":")).replace("<", r"\u003c")
diagnostics = json.dumps(report, ensure_ascii=False, separators=(",", ":")).replace("<", r"\u003c")
page = (WEB / "index.html").read_text(encoding="utf-8")
for token, file in [("/*STYLE*/", "style.css"), ("/*APP*/", "app.js")]:
    page = page.replace(token, (WEB / file).read_text(encoding="utf-8"))
DIST.mkdir(exist_ok=True)
(DIST / "index.html").write_text(page.replace("/*REPORT*/", diagnostics).replace("/*DATA*/", payload),
                                encoding="utf-8")
print(len(laws), "법령", len(articles), "조문", sum("code" in a for a in articles), "개별 정의 수록 조문")
