import KoreanLaw.Checked
import Lean.Data.Json

open KoreanLaw Lean

private def endingText : Ending → String
  | .must => "의무"
  | .can => "가능"
  | .cannot => "금지·제한"
  | .presumed => "추정"
  | .deemed => "간주"
  | .appliedMutatisMutandis => "준용"
  | .penalty => "형벌"
  | .other => ""

private def clauseJson (c : Clause) (i : Nat) : Json :=
  let paragraph := match c.original.part with
    | .paragraph n => n
    | _ => 0
  let unsplit := [("connective", c.unsplitConnective?), ("sentence", c.unsplitSentence?)]
    |>.filterMap fun (key, part) => part.map fun s => (key, toJson s)
  Json.mkObj [("i", toJson i), ("n", toJson paragraph),
    ("when", toJson c.condition), ("except", toJson c.exceptWhen),
    ("unsplit", Json.mkObj unsplit),
    ("effect", toJson c.effect), ("form", toJson (endingText c.ending))]

private def articleJson (a : Article) : Json := Id.run do
  let mut cs := #[]
  let mut j := 0
  for c in a.clauses do
    while j < a.lines.size && a.lines[j]!.part != c.original.part do j := j + 1
    cs := cs.push (clauseJson c j)
    j := j + 1
  return Json.mkObj [("num", toJson a.number.label), ("title", toJson a.heading),
    ("path", toJson a.path), ("deleted", toJson a.deleted), ("clauses", Json.arr cs),
    ("lines", toJson (a.lines.map (·.text)))]

private def refJson (r : Consistency.Ref) : Json :=
  Json.mkObj [("seq", toJson (edition r.code).seq), ("num", toJson r.number.label),
    ("paragraph", toJson r.paragraph)]

private def findingJson (f : Consistency.Finding) : Json :=
  Json.mkObj [("internal", toJson f.internal), ("kind", toJson f.kind.label),
    ("first", refJson f.first), ("second", (f.second.map refJson).getD Json.null),
    ("reason", toJson f.reason)]

private def reportJson (r : Consistency.Report) : Json :=
  Json.mkObj [("articles", toJson r.articles), ("clauses", toJson r.clauses),
    ("rules", toJson r.rules), ("pairs", toJson r.pairs), ("definitions", toJson r.definitions),
    ("findings", Json.arr (r.findings.map findingJson))]

def main : IO Unit := do
  for code in Code.all do
    let e := edition code
    let law := Json.mkObj [("name", toJson code.title), ("seq", toJson e.seq),
      ("date", toJson e.effective), ("url", toJson e.url), ("description", toJson e.description),
      ("preamble", toJson e.preamble), ("addenda", toJson e.addenda),
      ("articles", Json.arr (e.articles.map articleJson))]
    IO.println law.compress
  IO.println (reportJson Consistency.checkAll).compress
