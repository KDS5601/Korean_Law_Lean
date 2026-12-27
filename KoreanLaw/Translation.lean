import KoreanLaw.Source
import KoreanLaw.Priority
import KoreanLaw.Terms
import KoreanLaw.SentenceMap

/-!
조·항의 문장 구조를 Lean으로 옮긴다. 원문의 일부만 떼어 법적 효과를 결정하지 않는다.
복수 문장은 개별 명제와의 대응을 확인했거나 한 문장에 배제 단서가 붙은 경우에만 분리한다.
-/

namespace KoreanLaw

/-- 종결 표현을 구별한다. '할 수 있다'가 구체적으로 어떤 권한인지는 별개이다. -/
inductive Ending where
  | must | can | cannot | presumed | deemed | appliedMutatisMutandis | penalty | other
  deriving Repr, BEq, Inhabited

/-- 번호 없는 본문 또는 한 항. 열거된 호·목은 해당 본문과 함께 읽는다. -/
structure Clause where
  original : Line
  lineIndex : Nat := 0
  context : TranslationContext := {}
  declarations : Array Registered := #[]
  sentenceMap : Option SentenceMap := none
  items : Array Line := #[]
  condition : Option String := none
  exceptWhen : Option String := none
  effect : String
  ending : Ending := .other
  deriving Repr, Inhabited

namespace Clause

private def endingOf (s : String) : Ending :=
  if s.endsWith "야 한다." then .must
  else if s.endsWith " 수 있다." then .can
  else if s.endsWith " 수 없다." || s.endsWith "지 못한다." ||
      s.endsWith "여서는 아니 된다." || s.endsWith "여서는 안 된다." then .cannot
  else if s.endsWith " 추정한다." || s.endsWith " 추정된다." then .presumed
  else if s.endsWith "로 본다." || s.endsWith " 간주한다." then .deemed
  else if s.endsWith " 준용한다." then .appliedMutatisMutandis
  else if s.endsWith " 처한다." then .penalty
  else .other

private def markers := [" 경우에는", " 때에는"]

/-- '다만 … 그러하지 아니하다'처럼 앞 문장의 적용만 배제하는 단서. -/
private def separateException (s : String) : String × Option String := Id.run do
  for sep in [". 다만, ", ". 그러나 "] do
    if let [main, tail] := s.splitOn sep then
      if let [ex, ""] := tail.splitOn " 그러하지 아니하다." then
        if !ex.contains "." && markers.any (ex.endsWith ·) then
          return (main ++ ".", some ex)
  return (s, none)

/-- 괄호 안의 조건을 항 전체에 적용하지 않는다. -/
private def separateCondition (s : String) : Option String × String := Id.run do
  for marker in markers do
    if let [before, after] := s.splitOn (marker ++ " ") then
      if !before.isEmpty && !after.isEmpty &&
          !markers.any (fun m => before.contains m || after.contains m) &&
          !before.contains "(" && !before.contains "“" && !before.contains "「" then
        return (some (before ++ marker), after)
  return (none, s)

/-- 원래의 항 번호와 개정 이력은 original에 남기고 문장 부분만 나눈다. -/
private def readLine (line : Line) : Option Clause := do
  let raw := match line.part with
    | .paragraph _ => (line.text.drop 1).trimAscii.toString
    | _ => line.text
  let text := if raw.endsWith ">" then (raw.splitOn " <").headD raw else raw
  guard (text != "삭제")
  let (main, exceptWhen) := separateException text
  if !main.endsWith "." || (main.dropEnd 1).toString.contains "." then
    return { original := line, effect := text }
  let (condition, effect) := separateCondition main
  return { original := line, condition, exceptWhen, effect, ending := endingOf effect }

/-- 대응을 확인한 문장마다 조건·단서를 읽되 근거 위치와 문맥은 원래 항을 따른다.
대응이 없으면 항 단위의 보수적인 분석을 유지한다. -/
def sentenceParts (c : Clause) : List Clause :=
  match c.sentenceMap with
  | none => [c]
  | some m => m.sentences.toList.map fun s =>
    let line := Line.mk .body s.text
    let part := (readLine line).getD { original := line, effect := s.text }
    -- 근거를 대조한 한 문장은 괄호 안에 마침표가 있어도 본문의 종결 표현을 읽는다.
    { part with lineIndex := c.lineIndex, context := c.context, ending := endingOf part.effect }

private def connective? (c : Clause) : Option String := do
  let cues := markers.map (· ++ " ") ++
    ["다만, ", "다만 ", "그러나 ", "제외하고는 ", "에도 불구하고 "]
  let cue ← cues.find? (fun cue => c.effect.contains cue)
  return cue.trimAscii.toString

/-- 문장을 연결해도 개별 문장에 남은 조건·단서는 따로 검사한다. -/
def unsplitConnective? (c : Clause) : Option String :=
  c.sentenceParts.findSome? connective?

/-- 한 효과에 둘 이상의 문장이 남은 경우, 강조할 다음 문장을 돌려준다.
날짜, 번호, 괄호 안의 용어 설명(“말한다. 이하 같다” 등)은 문장 경계로 세지 않는다. -/
private def nextSentence? (c : Clause) : Option String := Id.run do
  let parts := (c.effect.replace "\n" " ").splitOn ". "
  if parts.length < 2 then return none
  let advance := fun (d : Nat) (ch : Char) =>
    if ch == '(' then d + 1 else if ch == ')' then d - 1 else d
  let nested := c.effect.contains '(' && c.effect.foldl advance 0 == 0
  let mut depth := 0
  for before in parts, after in parts.drop 1 do
    if nested then
      depth := before.foldl advance depth
      if depth > 0 then continue
    if (before.endsWith "다" || before.endsWith "요") && !after.trimAscii.isEmpty then
      return some after.trimAscii.toString
  return none

def unsplitSentence? (c : Clause) : Option String :=
  c.sentenceParts.findSome? nextSentence?

private def singleProp (c : Clause) (fact : String → Prop) (result : Ending → String → Prop) : Prop :=
  let conclusion := result c.ending c.effect
  match c.condition, c.exceptWhen with
  | some h, some ex => fact h ∧ ¬ fact ex → conclusion
  | some h, none => fact h → conclusion
  | none, some ex => ¬ fact ex → conclusion
  | none, none => conclusion

/-- 문장별 대응이 있으면 각 문장의 조건과 효과를 해석한 다음 논리곱으로 결합한다.
각 문구의 의미는 원문과 열거 항목을 포함한 문맥에서 제공한다. -/
def toProp (c : Clause) (fact : String → Prop) (result : Ending → String → Prop) : Prop :=
  match c.sentenceParts with
  | s :: ss => ss.foldl (fun p t => p ∧ t.singleProp fact result) (s.singleProp fact result)
  | [] => c.singleProp fact result

/-- 정의·약칭의 근거와 소속을 조건, 예외, 효과의 해석 함수에 함께 전달한다. -/
def toContextProp (c : Clause) (fact : TranslationContext → String → Prop)
    (result : TranslationContext → Ending → String → Prop) : Prop :=
  c.toProp (fact c.context) (result c.context)

end Clause

/-- 조 제목은 남아 있고 모든 항에 각각 삭제 표시가 붙어 있는 경우. -/
def Article.allParagraphsDeleted (a : Article) : Bool := Id.run do
  let mut seen := false
  for l in a.lines do
    match l.part with
    | .note => continue
    | .paragraph _ =>
      let text := (l.text.drop 1).trimAscii.toString
      unless (text.splitOn " <").head? == some "삭제" do return false
      seen := true
    | _ => return false
  return seen

/-- 삭제된 조·항 및 개정 주석은 원문에서만 조회한다. -/
def Article.clauses (a : Article) : Array Clause := Id.run do
  if a.deleted then return #[]
  let mut out := #[]
  let mut current : Option Clause := none
  for line in a.lines, i in [:a.lines.size] do
    match line.part with
    | .body | .paragraph _ =>
      if let some c := current then out := out.push c
      current := (Clause.readLine line).map fun c => { c with lineIndex := i }
    | .note => continue
    | _ => current := current.map fun c => { c with items := c.items.push line }
  if let some c := current then out := out.push c
  return out

private def currentTitles := Consistency.Priority.index (Code.all.map edition)

/-- 명시적 인용 뒤에 나온 기관명을 소속 판정에 사용한다.
인용 원문과 조건은 보존하며 실제 우선 여부는 비교하는 두 조문에 따라 판단한다. -/
private def subjectText (p : Provision) (text : String) : String := Id.run do
  unless text.startsWith "「" && text.contains "에도 불구하고 " do return text
  let links := Consistency.Priority.read currentTitles ⟨p.code, p.number, p.paragraph⟩ text
  return ((Consistency.Priority.separate links text).map Prod.snd).getD text

/-- 조만 읽었을 때 알 수 없는 정의와 앞선 약칭을 같은 시행본에서 찾는다. -/
private def translateArticle (e : Edition) (ix : Terms.Index) (a : Article) : Array Clause := Id.run do
  let mut out := #[]
  let mut prior := ix.beginArticle e a
  for c in a.clauses do
    let paragraph := match c.original.part with | .paragraph n => n | _ => 0
    let p : Provision := ⟨e.code, e.seq, a.number, paragraph, none, c.lineIndex, c.original.text, ""⟩
    let mut terms := ix.references a paragraph c.lineIndex c.original.text
    if !c.items.isEmpty then
      for i in [c.lineIndex + 1:a.lines.size] do
        let line := a.lines[i]!
        match line.part with
        | .body | .paragraph _ => break
        | .note => continue
        | _ => terms := ix.references a paragraph i line.text terms
    let subject := subjectText p c.effect
    let committee := ix.owner? a p prior subject
    let organization := ix.officerBody? a p subject
    let declarations := e.declarationsFor p.label
    let sentenceMap := if c.items.isEmpty && c.condition.isNone && c.exceptWhen.isNone then
        SentenceMap.find? e p.label c.effect
      else none
    out := out.push { c with context := { terms, committee, organization }, declarations, sentenceMap }
    -- 소위원회의 신설만으로 이 조의 ‘위원장’ 등을 하위 기관에 귀속시키지 않는다.
    let inferred := ix.advance a p prior
    let councils := declarations.filter fun d =>
      d.installation.isSome && ["위원회", "심의회", "협의회"].any (d.name.endsWith ·)
    prior := match councils.toList with
      | [d] =>
        let subordinate := ["소위원회", "분과위원회", "전문위원회"].any (d.name.endsWith ·)
        -- 제목이 ‘분쟁조정협의회’처럼 짧아도 설치항의 정식 명칭을 유지한다.
        let shortName : String := (d.name.splitOn " ").getLast?.getD d.name
        let shortTitle : Bool := decide (3 < shortName.length) && a.heading.contains shortName
        if subordinate && !a.heading.contains d.name then prior
        else if a.heading.contains d.name || shortTitle || inferred.any (fun x =>
            x.source.number == p.number && x.source.line == p.line && d.name.endsWith x.name)
          then some ⟨d.name, p⟩
        else inferred
      | _ => inferred
  return out

/-- 조문 순서를 유지한다. 삭제 표시는 빈 배열로 남긴다. -/
def Edition.translate (e : Edition) : Array (Array Clause) :=
  e.articles.map (translateArticle e (Terms.index e))

def Edition.translate? (e : Edition) (main : Nat) (sub : Nat := 0) : Option (Array Clause) :=
  (e.find? main sub).map (translateArticle e (Terms.index e))

end KoreanLaw
