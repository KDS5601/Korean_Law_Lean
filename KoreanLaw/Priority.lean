import KoreanLaw.Hierarchy
import KoreanLaw.Source.Types
import Std.Data.HashMap.Basic

/-! 다른 법률과의 관계. 명시한 조·항을 본문에서 찾아 연결한다.
제명으로 법률 전체를 정렬하지 않고, 특정한 관계를 다른 사안에 전파하지 않는다. -/

namespace KoreanLaw.Consistency

structure Ref where
  code : Code
  number : Number
  paragraph : Nat := 0
  deriving Repr, Inhabited, BEq

def Ref.label (r : Ref) : String :=
  r.code.title ++ " " ++ r.number.label ++ (if r.paragraph = 0 then "" else s!"제{r.paragraph}항")

inductive PriorityKind where
  | express | fallback | precedence | scoped | crossLevel
  deriving Repr, Inhabited, BEq

def PriorityKind.label : PriorityKind → String
  | .express => "명시적 특례"
  | .fallback => "특별규정이 없을 때 적용"
  | .precedence => "우선 적용 조항"
  | .scoped => "사안별 특칙"
  | .crossLevel => "위계가 다른 규정 인용"

structure Priority where
  source : Ref
  kind : PriorityKind
  target : Option Ref := none
  basis : String := ""
  deriving Repr, Inhabited

namespace Priority

abbrev Index := Std.HashMap String Edition

def index (editions : List Edition) : Index :=
  editions.foldl (fun ix e => ix.insert e.code.title e) {}

private def positive? (s : String) : Option Nat := do
  let n ← s.toNat?
  guard (0 < n && toString n == s)
  return n

/-- 명시한 조·가지번호·항을 정확히 읽는다. 호, 본문·단서 한정, 범위 인용은 확대하지 않는다. -/
private def cited? (e : Edition) (s : String) : Option Ref := do
  let [main, rest] := (s.dropPrefix "제").toString.splitOn "조" | none
  let n ← positive? main
  let (sub, tail) ← if rest.startsWith "의" then do
      let digits := (rest.drop 1).takeWhile Char.isDigit
      let sub ← positive? digits.toString
      pure (sub, (rest.drop (1 + digits.toString.length)).toString)
    else pure (0, rest)
  let para ← if tail.isEmpty then pure 0 else do
    guard (tail.startsWith "제" && tail.endsWith "항")
    positive? ((tail.drop 1).dropEnd 1).toString
  let a ← e.find? n sub
  guard (!a.deleted)
  if para != 0 then
    guard (a.lines.any fun l => l.part == .paragraph para && !(l.text.drop 1).trimAscii.startsWith "삭제")
  let r := Ref.mk e.code a.number para
  guard (s == a.number.label ++ (if para == 0 then "" else s!"제{para}항"))
  return r

private def direct? (ix : Index) (src : Ref) (part : String) : Option Priority := do
  let [title, body] := part.splitOn "」" | none
  let target ← ix[title]?
  guard (src.code != target.code)
  let kind := if target.code.instrument.rank == src.code.instrument.rank then
      PriorityKind.express else .crossLevel
  let citation :: _ :: _ := body.splitOn "에도 불구하고" | none
  let ref ← cited? target (citation.trimAscii.toString.dropSuffix "의 규정").toString
  return ⟨src, kind, some ref, "「" ++ title ++ "」" ++ citation ++ "에도 불구하고"⟩

/-- 실제 조문과 함께 표시할 적용 근거. '다른 법률'만으로 상대 법률을 추측하지 않는다.
문장 중간의 인용과 단서는 탐색용이다. 자동 비교에는 단독 선행 인용만 쓴다. -/
def read (ix : Index) (src : Ref) (text : String) : Array Priority := Id.run do
  let mut result := #[]
  if text.contains "에도 불구하고" then
    for part in (text.splitOn "「").drop 1 do
      if let some link := direct? ix src part then result := result.push link
  if text.contains "다른 법률" || text.contains "다른 법령" then
    if text.contains "특별한 규정" &&
        ["없는", "없으면", "있으면", "있는 경우", "있을 때"].any (text.contains ·) then
      result := result.push { source := src, kind := .fallback }
    if ["우선하여 적용", "우선 적용", "우선하여 이 법을 적용"].any (text.contains ·) then
      result := result.push { source := src, kind := .precedence }
  -- 제64조는 민법을 직접 인용하지 않는다. 두 규정이 실제로 겹치는 채권 시효에만 연결한다.
  if src == ⟨.commercial, ⟨64, 0⟩, 0⟩ && text.startsWith "상행위로 인한 채권은 본법에 다른 규정이 없는 때에는 5년간" then
    if let some civil := ix[Code.civil.title]? then
      if let some a := civil.find? 162 then
        if !a.deleted && a.lines.any (fun l => l.part == .paragraph 1 && l.text.contains "채권은 10년간") then
          result := result.push ⟨src, .scoped, some ⟨.civil, a.number, 1⟩,
            "상행위로 인한 채권의 시효에 한정합니다. 상법의 다른 규정과 더 짧은 시효를 먼저 확인합니다."⟩
  return result

/-- 하나의 명시적 특례가 효과 바로 앞에 있는 경우만 분리한다. 나머지 조건과 예외는 그대로 둔다. -/
def separate (links : Array Priority) (effect : String) : Option (Ref × String) := do
  let #[link] := links | none
  guard ((link.kind == .express || link.kind == .crossLevel) && effect.startsWith (link.basis ++ " "))
  let target ← link.target
  return (target, (effect.dropPrefix (link.basis ++ " ")).toString)

end Priority
end KoreanLaw.Consistency
