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

private def contextJson (c : Clause) : List (String × Json) := Id.run do
  let entry := fun (kind word : String) (p : Provision) =>
    Json.mkObj [("kind", toJson kind), ("word", toJson word), ("num", toJson p.number.label),
      ("i", toJson p.line), ("label", toJson p.label)]
  let mut refs := #[]
  if let some x := c.context.committee then
    refs := refs.push (entry "소속" x.name x.source)
  if let some x := c.context.organization then
    refs := refs.push (entry "소속" x.name x.source)
  for t in c.context.terms do
    let kind := if t.kind == .definition then "정의" else "약칭"
    refs := refs.push (entry kind t.word t.source)
  let links := if refs.isEmpty then [] else [("refs", Json.arr refs)]
  if c.declarations.isEmpty then return links
  let entries := c.declarations.map fun d =>
    let kind := match d.installation with
      | none => "용어 정의"
      | some .required => "설치 의무"
      | some .optional => "설치 재량"
      | some .qualified => "설치 조건·예외"
      | some .jurisdiction => "설치·관할"
    Json.mkObj [("name", toJson d.name), ("ref", toJson d.citation), ("kind", toJson kind)]
  return ("declarations", Json.arr entries) :: links

private def clauseJson (c : Clause) : Json :=
  let paragraph := match c.original.part with
    | .paragraph n => n
    | _ => 0
  let unsplit := [("connective", c.unsplitConnective?), ("sentence", c.unsplitSentence?)]
    |>.filterMap fun (key, part) => part.map fun s => (key, toJson s)
  let mapping := match c.sentenceMap with
    | none => []
    | some m =>
      let rows := m.sentences.map fun s =>
        Json.mkObj [("text", toJson s.text), ("propositions", toJson s.propositions)]
      [("mapping", Json.mkObj [("definition", toJson m.definition), ("sentences", Json.arr rows)])]
  Json.mkObj <| contextJson c ++ mapping ++ [("i", toJson c.lineIndex), ("n", toJson paragraph),
    ("when", toJson c.condition), ("except", toJson c.exceptWhen),
    ("unsplit", Json.mkObj unsplit),
    ("effect", toJson c.effect), ("form", toJson (endingText c.ending))]

private def articleJson (a : Article) (clauses : Array Clause) : Json :=
  let removed := if a.allParagraphsDeleted then [("allParagraphsDeleted", toJson true)] else []
  Json.mkObj <| removed ++ [("num", toJson a.number.label), ("title", toJson a.heading),
    ("path", toJson a.path), ("deleted", toJson a.deleted), ("clauses", Json.arr (clauses.map clauseJson)),
    ("lines", toJson (a.lines.map (·.text)))]

private def refJson (r : Consistency.Ref) : Json :=
  Json.mkObj [("seq", toJson (edition r.code).seq), ("num", toJson r.number.label),
    ("paragraph", toJson r.paragraph)]

private def findingJson (f : Consistency.Finding) : Json :=
  Json.mkObj [("internal", toJson f.internal), ("vertical", toJson f.vertical), ("kind", toJson f.kind.label),
    ("first", refJson f.first), ("second", (f.second.map refJson).getD Json.null),
    ("reason", toJson f.reason)]

private def priorityJson (p : Consistency.Priority) : Json :=
  Json.mkObj [("kind", toJson p.kind.label), ("source", refJson p.source),
    ("target", (p.target.map refJson).getD Json.null), ("basis", toJson p.basis)]

private def stepJson : Review.Step → Json
  | .result heading detail refs => Json.mkObj [("title", toJson heading), ("detail", toJson detail),
      ("refs", Json.arr (refs.toArray.map refJson))]
  | .ask question refs yes no => Json.mkObj [("title", toJson question),
      ("refs", Json.arr (refs.toArray.map refJson)), ("yes", stepJson yes), ("no", stepJson no)]

private def guideJson (guide : String × Review.Step) : Json :=
  Json.mkObj [("label", toJson guide.1), ("start", stepJson guide.2)]

private def effectJson (e : Review.Effect) : Json :=
  Json.mkObj [("basis", refJson e.basis), ("force", toJson e.force.label), ("scope", toJson e.scope)]

private def reportJson (r : Consistency.Report) : Json :=
  Json.mkObj [("articles", toJson r.articles), ("clauses", toJson r.clauses),
    ("rules", toJson r.rules), ("pairs", toJson r.pairs), ("definitions", toJson r.definitions),
    ("priorities", Json.arr (r.priorities.map priorityJson)),
    ("preferred", Json.arr (r.preferred.map fun (a, b) => Json.arr #[refJson a, refJson b])),
    ("guides", Json.arr (Review.guides.toArray.map guideJson)),
    ("effects", Json.arr (Review.reviewed.toArray.map effectJson)),
    ("findings", Json.arr (r.findings.map findingJson))]

def main : IO Unit := do
  for code in Code.all do
    let e := edition code
    let law := Json.mkObj [("instrument", toJson code.instrument.label),
      ("governingAct", toJson (code.governingAct?.map fun c => (edition c).seq)),
      ("name", toJson code.title), ("seq", toJson e.seq),
      ("date", toJson e.effective), ("url", toJson e.url), ("description", toJson e.description),
      ("preamble", toJson e.preamble), ("addenda", toJson e.addenda),
      ("articles", Json.arr (Array.zipWith articleJson e.articles e.translate))]
    IO.println law.compress
  IO.println (reportJson Consistency.checkAll).compress
