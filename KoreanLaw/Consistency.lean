import KoreanLaw.Translation
import Std.Data.HashMap.Basic

/-! 동일한 적용 문맥에서 두 제약이 공통값을 가질 수 있는지 검사한다.
문구를 제약으로 읽는 범위와 제약 사이의 수학적 판정을 분리한다. -/

namespace KoreanLaw.Consistency

/-- 자연수 구간 [lo, stop). 상한을 생략하면 위로 열려 있다. -/
structure Range where
  lo : Nat := 0
  stop : Option Nat := none
  deriving Repr, Inhabited

def Range.holds (r : Range) (n : Nat) : Prop :=
  r.lo ≤ n ∧ ∀ u, r.stop = some u → n < u

def Range.meet (a b : Range) : Range :=
  ⟨max a.lo b.lo, match a.stop, b.stop with
    | some x, some y => some (min x y)
    | x, none | none, x => x⟩

def Range.empty (r : Range) : Bool := r.stop.any (· ≤ r.lo)

theorem Range.empty_iff (r : Range) : r.empty = true ↔ ¬ ∃ n, r.holds n := by
  rcases r with ⟨l, _ | u⟩
  · simp [empty, holds]
    exact ⟨l, Nat.le_refl l⟩
  · simp [empty, holds]
    exact ⟨fun h _ hl => Nat.le_trans h hl, fun h => h l (Nat.le_refl _)⟩

theorem Range.meet_iff (a b : Range) (n : Nat) :
    (a.meet b).holds n ↔ a.holds n ∧ b.holds n := by
  rcases a with ⟨x, _ | u⟩ <;> rcases b with ⟨y, _ | v⟩ <;>
    simp [meet, holds] <;> omega

theorem Range.conflict_iff (a b : Range) :
    (a.meet b).empty = true ↔ ¬ ∃ n, a.holds n ∧ b.holds n := by
  simp only [empty_iff, meet_iff]

def Range.exact (n : Nat) : Range := ⟨n, some (n + 1)⟩

/-- 동일 행위에 대해 의무와 명시적 허용은 허용 가능성을 요구하고, 금지는 이를 배제한다. -/
def permitted (yes : Bool) : Range := .exact (if yes then 1 else 0)

theorem permission_conflict : ¬ ∃ n, (permitted true).holds n ∧ (permitted false).holds n :=
  (Range.conflict_iff _ _).mp (by decide)

structure Ref where
  code : Code
  number : Number
  paragraph : Nat := 0
  deriving Repr, Inhabited

def Ref.label (r : Ref) : String :=
  r.code.title ++ " " ++ r.number.label ++ (if r.paragraph = 0 then "" else s!"제{r.paragraph}항")

inductive Kind where
  | action | quantity | unreachable | definition
  deriving Repr, BEq, Inhabited

def Kind.label : Kind → String
  | .action => "같은 행위의 허용·금지 충돌"
  | .quantity => "수치 범위 충돌"
  | .unreachable => "동시에 성립할 수 없는 조건"
  | .definition => "Lean 명제의 모순"

structure Finding where
  kind : Kind
  first : Ref
  second : Option Ref := none
  reason : String
  deriving Repr, Inhabited

def Finding.internal (f : Finding) : Bool :=
  f.second.all fun r => r.code == f.first.code && r.number == f.first.number

def Finding.label (f : Finding) : String :=
  let side := if f.internal then "조문 내부" else "조문 간"
  let other := f.second.map (fun r => " ↔ " ++ r.label) |>.getD ""
  s!"[{side} · {f.kind.label}] {f.first.label}{other}\n  {f.reason}"

structure Report where
  articles : Nat := 0
  clauses : Nat := 0
  rules : Nat := 0
  pairs : Nat := 0
  definitions : Nat := 0
  findings : Array Finding := #[]
  deriving Inhabited

def Report.summary (r : Report) : String :=
  s!"본문 {r.articles}개 조문 · 본문 및 항 {r.clauses}개 · 비교 규칙 {r.rules}개 · 비교 {r.pairs}쌍 · 개별 명제 {r.definitions}개\n" ++
  s!"모순 후보 {r.findings.size}건. 검사 가능한 범위의 결과이며 법률의 유효성이나 적용 순위를 판단하지 않습니다."

/-- 직위의 소속을 알 수 없으면 그 조 안에서만 같은 직위로 취급한다. -/
private inductive Scope where
  | general
  | committee (name : String)
  | article (law : String) (main sub : Nat)
  deriving BEq, Hashable, Inhabited

/-- 약칭은 법령별로 해석하고, 생략된 소속은 각 조의 제목과 앞선 항에서 찾는다. -/
private structure CommitteeContext where
  aliases : Std.HashMap String String := {}
  current : Option String := none

private def hangul (c : Char) : Bool := '가' ≤ c && c ≤ '힣'

private def namedCommittee? (text : String) : Option String := do
  let before :: _ :: _ := text.splitOn "위원회" | none
  let stem := before.takeEndWhile hangul
  guard !stem.isEmpty
  return stem.toString ++ "위원회"

private def CommitteeContext.beginArticle (ctx : CommitteeContext) (a : Article) : CommitteeContext :=
  let name := namedCommittee? a.heading <|> namedCommittee? a.path
  { ctx with current := name.map fun n => ctx.aliases.getD n n }

private def CommitteeContext.advance (ctx : CommitteeContext) (text : String) : CommitteeContext := Id.run do
  unless text.contains "위원회" do return ctx
  -- 법문에 선언된 정식 명칭과 약칭을 연결한다. '위원회' 자체는 다른 조로 넘기지 않는다.
  if let before :: rest :: _ := text.splitOn "위원회(이하 " then
    let stem := before.takeEndWhile hangul
    let alias := ((rest.dropWhile fun c => c == '“' || c == '"').takeWhile hangul).toString
    if !stem.isEmpty && alias.endsWith "위원회" then
      let full := stem.toString ++ "위원회"
      let aliases := if alias == "위원회" then ctx.aliases else ctx.aliases.insert alias full
      return ⟨aliases, some full⟩
  let some name := namedCommittee? text | return ctx
  let start := text.dropWhile fun c => c.isWhitespace || ('①' ≤ c && c ≤ '⑳')
  -- 단순히 다른 위원회에 의견을 묻거나 통보하는 문구는 소속을 바꾸지 않는다.
  if start.startsWith (name ++ "는") || start.startsWith (name ++ "의 위원") ||
      text.contains (name ++ "를 둔다") || text.contains (name ++ "를 설치") then
    return { ctx with current := some (ctx.aliases.getD name name) }
  return ctx

private def memberRole (s : String) : Bool :=
  s.startsWith "위원" || s.startsWith "부위원장" || s.startsWith "위촉위원" ||
    s.startsWith "상임위원" || s.startsWith "비상임위원"

/-- '○○위원회의 위원'과 그 위원회를 앞에서 밝힌 '위원'은 같은 대상을 가리킨다.
위원과 위원장, 임기와 인원 등 직위와 속성은 원래 대상 문구에 남긴다. -/
private def CommitteeContext.target (ctx : CommitteeContext) (r : Ref) (s : String) :
    Scope × String := Id.run do
  unless s.contains "위원" do return (.general, s)
  let implied : Scope := match ctx.current with
    | some name => .committee name
    | none => .article r.code.title r.number.main r.number.sub
  if s.contains "위원회" then
    let first := s.takeWhile (!·.isWhitespace)
    let name := (first.dropSuffix "의").toString
    let role := (s.dropPrefix first).trimAscii.toString
    if name.endsWith "위원회" && memberRole role then
      if name == "위원회" then return (implied, role)
      return (.committee (ctx.aliases.getD name name), role)
  if memberRole s then return (implied, s)
  return (.general, s)

/-- 적용 조건, 예외, 직위의 소속, 대상 문구와 단위를 모두 보존한다. -/
private structure Key where
  condition : Option String
  exceptWhen : Option String
  scope : Scope
  subject : String
  unit : String
  deriving BEq, Hashable, Inhabited

private structure Rule where
  key : Key
  origin : Ref
  range : Range
  evidence : String
  deriving Inhabited

private def words (s : String) : List String := (s.splitOn " ").filter (!·.isEmpty)

/-- 어미가 대응하는 경우만 묶는다. '하여야'와 '할 수 있다'끼리는 충돌하지 않는다. -/
private def action? (s : String) : Option (String × Bool × String) := Id.run do
  let forms := [
    ("하여야 한다.", "하다", true, "의무"), ("해야 한다.", "하다", true, "의무"),
    ("하여서는 아니 된다.", "하다", false, "금지"), ("해서는 아니 된다.", "하다", false, "금지"),
    ("하여서는 안 된다.", "하다", false, "금지"), ("해서는 안 된다.", "하다", false, "금지"),
    ("하지 못한다.", "하다", false, "금지"), ("할 수 없다.", "하다", false, "금지"),
    ("할 수 있다.", "하다", true, "허용"),
    (" 수 있다.", " 수", true, "허용"), (" 수 없다.", " 수", false, "금지"),
    ("야 한다.", "", true, "의무"), ("서는 아니 된다.", "", false, "금지"),
    ("서는 안 된다.", "", false, "금지")]
  for (ending, stem, positive, label) in forms do
    if s.endsWith ending then
      let base := (s.dropSuffix ending).trimAscii.toString
      if base.isEmpty || base.endsWith "아니" || base.endsWith "않아" then return none
      return some (base ++ stem, positive, label)
  return none

private def bound? (n : Nat) (s : String) : Option (Range × String) := Id.run do
  for (name, interval) in [("이상", Range.mk n none), ("초과", ⟨n + 1, none⟩),
      ("이하", ⟨0, some (n+1)⟩), ("이내", ⟨0, some (n+1)⟩), ("미만", ⟨0, some n⟩)] do
    if s.startsWith name then return some (interval, (s.dropPrefix name).trimAscii.toString)
  return none

private def measure? (s : String) : Option (Nat × String × String) := do
  let digits := s.takeWhile Char.isDigit
  let n ← digits.toNat?
  let rest := (s.dropPrefix digits).toString
  let unit ← ["개월", "명", "인", "개", "회", "세", "일", "주", "년", "시간", "좌"].find? (rest.startsWith ·)
  return (n, unit, (rest.dropPrefix unit).trimAscii.toString)

/-- 정해진 수치 하나 또는 같은 단위의 연속된 두 경계만 읽는다.
'또는'으로 이어진 두 범위를 교집합으로 바꾸지 않는다. -/
private def numeric? (s : String) (guardPart : Bool) : Option (String × String × Range) := do
  let ws := words s
  let before := ws.takeWhile fun w => !(w.takeWhile Char.isDigit).toNat?.isSome
  guard (!before.isEmpty)
  let subject := String.intercalate " " before
  let (n, unit, tail) ← measure? (String.intercalate " " (ws.drop before.length))
  let (a, after) := (bound? n tail).getD (.exact n, tail)
  let mut interval := a
  let mut ending := after
  for joiner in ["이고, ", "이며, ", "이고 ", "이며 ", "이면서 ", ""] do
    if after.startsWith joiner then
      if let some (m, u, rest) := measure? (after.dropPrefix joiner).toString then
        guard (u == unit)
        let (b, last) ← bound? m rest
        interval := a.meet b
        ending := last
        break
  if guardPart then
    guard (["인 경우에는", "인 때에는", "일 경우에는", "일 때에는"].contains ending)
  else
    guard (["으로 한다.", "로 한다.", "이어야 한다.", "여야 한다.", "이다."].contains ending)
  return (subject, unit, interval)

private def readRule? (c : Clause) (origin : Ref) (ctx : CommitteeContext) : Option Rule := do
  let key := fun subject unit =>
    let (scope, role) := ctx.target origin subject
    Key.mk c.condition c.exceptWhen scope role unit
  if let some (subject, unit, r) := numeric? c.effect false then
    return ⟨key subject unit, origin, r, c.effect⟩
  let (subject, positive, label) ← action? c.effect
  return ⟨key subject "", origin, permitted positive, label⟩

private def sameContext (a b : Rule) : Finding :=
  let (kind, reason) := if a.key.unit.isEmpty then
      (Kind.action, s!"‘{a.key.subject}’에 대해 {a.evidence}와 {b.evidence}가 함께 요구됩니다.")
    else
      (Kind.quantity, s!"{a.evidence} / {b.evidence} 두 범위에 공통된 자연수 값이 없습니다.")
  let reason := match a.key.scope with
    | .committee name => s!"{name} · {reason}"
    | _ => reason
  { kind, first := a.origin, second := some b.origin, reason }

/-- 조건과 예외, 행위 또는 수치 대상이 같은 규칙만 묶는다.
이미 불가능한 단일 구간은 그 자체만 보고하고 다른 조문과 중복 집계하지 않는다. -/
def scan (editions : List Edition) : Report := Id.run do
  let mut report : Report := {}
  let mut index : Std.HashMap Key (Array Rule) := {}
  for e in editions do
    let mut ctx : CommitteeContext := {}
    for a in e.articles do
      if a.deleted then continue
      ctx := ctx.beginArticle a
      report := { report with articles := report.articles + 1 }
      for c in a.clauses do
        let prior := ctx
        -- 비교에서 제외되는 복합 문장이나 열거 항목의 머리말도 뒤의 항에 소속을 제공한다.
        ctx := ctx.advance c.original.text
        report := { report with clauses := report.clauses + 1 }
        if !c.items.isEmpty || c.unsplitConnective?.isSome || c.unsplitSentence?.isSome then continue
        let paragraph := match c.original.part with | .paragraph n => n | _ => 0
        let ref := Ref.mk e.code a.number paragraph
        if let some cond := c.condition then
          if c.exceptWhen == some cond then
            let f : Finding :=
              { kind := .unreachable, first := ref,
                reason := s!"적용 조건과 배제 조건이 모두 ‘{cond}’입니다. 적용하려면 P와 ¬P가 동시에 필요합니다." }
            report := { report with findings := report.findings.push f }
            continue
          if let some (_, _, range) := numeric? cond true then
            if range.empty then
              let f : Finding :=
                { kind := .unreachable, first := ref,
                  reason := s!"‘{cond}’의 수치 조건을 모두 만족하는 자연수가 없습니다." }
              report := { report with findings := report.findings.push f }
              continue
        let some r := readRule? c ref prior | continue
        report := { report with rules := report.rules + 1 }
        if r.range.empty then
          let f : Finding :=
            { kind := .unreachable, first := ref,
              reason := s!"‘{c.effect}’의 수치 조건을 모두 만족하는 자연수가 없습니다." }
          report := { report with findings := report.findings.push f }
          continue
        let previous := index.getD r.key #[]
        report := { report with pairs := report.pairs + previous.size }
        for p in previous do
          if (p.range.meet r.range).empty then
            report := { report with findings := report.findings.push (sameContext p r) }
        index := index.insert r.key (previous.push r)
  return report

end KoreanLaw.Consistency
