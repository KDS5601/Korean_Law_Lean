import KoreanLaw.Registry
import Std.Data.HashMap.Basic

/-! 시행본 안에서 정의와 약칭의 근거를 찾는다. 정의의 단서나 인용 법률을
임의로 줄이거나, 이름이 같은 다른 법의 정의로 보충하지 않는다. -/

namespace KoreanLaw

/-- 문장과 함께 보관하는 근거. line은 조문 원문 안의 0부터 시작하는 줄 번호이다. -/
structure Provision where
  code : Code
  seq : Nat
  number : Number
  paragraph : Nat
  item : Option Number
  line : Nat
  text : String
  subitem : String := ""
  deriving Repr, Inhabited

def Provision.label (p : Provision) : String :=
  p.number.label ++ (if p.paragraph == 0 then "" else s!"제{p.paragraph}항") ++
    (match p.item with
    | none => ""
    | some n => s!"제{n.main}호" ++ (if n.sub == 0 then "" else s!"의{n.sub}")) ++ p.subitem

inductive TermKind where
  | definition | alias
  deriving Repr, BEq, Inhabited

structure TermUse where
  word : String
  kind : TermKind
  source : Provision
  committeeName : Option String := none
  organizationName : Option String := none
  declaration : Option Registered := none
  deriving Repr, Inhabited

/-- 명칭과 근거가 일치하는 해당 법령의 컴파일된 용어 선언을 참조한다. -/
def TermUse.refersTo {law : Code} (t : TermUse) (term : LegalTerm law) : Bool :=
  t.declaration.any fun d => d.law == law && d.citation == term.citation &&
    d.name == term.name && d.wording == term.wording

/-- 약칭의 철자만으로 정식 명칭을 추측하지 않는다. 소속은 별도로 기록한다. -/
structure Affiliation where
  name : String
  source : Provision
  deriving Repr, Inhabited

abbrev Committee := Affiliation

structure TranslationContext where
  terms : Array TermUse := #[]
  committee : Option Committee := none
  organization : Option Affiliation := none
  deriving Repr, Inhabited

namespace Terms

private inductive Scope where
  | law | chapter (path : String) | article | paragraph
  deriving Inhabited

private structure Entry where
  term : TermUse
  scope : Scope
  deriving Inhabited

structure Index where
  private entries : Std.HashMap Char (List Entry) := {}

private def circled (c : Char) : Bool :=
  ('①' ≤ c && c ≤ '⑳') || ('㉑' ≤ c && c ≤ '㉟') || ('㊱' ≤ c && c ≤ '㊿')

private def hangul (c : Char) : Bool := '가' ≤ c && c ≤ '힣'
private def wordChar (c : Char) : Bool := hangul c || c.isAlphanum

private def chapter? (a : Article) : Option String := do
  let levels := a.path.splitOn " / "
  let i ← levels.findIdx? fun level => (level.takeWhile (!·.isWhitespace)).contains "장"
  return String.intercalate " / " (levels.take (i + 1))

private def scope? (a : Article) : String → Option Scope
  | "" | "이 법에서" | "이 영에서" | "이 규칙에서" | "본법에서" => some .law
  | "이 장에서" => (chapter? a).map .chapter
  | "이 조에서" => some .article
  | "이 항에서" => some .paragraph
  | _ => none

private def Index.add (ix : Index) (t : TermUse) (scope : Scope) : Index :=
  if t.word.isEmpty then ix else
    let k := t.word.front
    ⟨ix.entries.insert k (⟨t, scope⟩ :: ix.entries.getD k [])⟩

/-- 따옴표 안에 약칭 선언이 들어가는 ‘정식명(이하 "약칭"이라 한다)’도 처리한다. -/
private def definition? (a : Article) (s : String) (defaultScope : Option Scope) :
    Option (List String × Scope) := do
  -- 민법 제98조 등의 구식 정의 구문. 수식어가 붙은 문장은 추정하지 않는다.
  if s.startsWith "본법에서 " then
    let [name, _] := (s.dropPrefix "본법에서 ").toString.splitOn "라 함은 " | none
    guard (name.toList.all hangul)
    return ([(name.dropSuffix "이").toString], .law)
  let before :: name :: rest :: more := s.splitOn "\"" | none
  let intro := (before.dropWhile fun c => c.isWhitespace || circled c ||
    c.isDigit || c == '의' || c == '.').trimAscii.toString
  let scope ← if intro.isEmpty then defaultScope else scope? a intro
  let (words, tail) ← if name.endsWith "(이하 " then do
      let close :: tail :: _ := more | none
      guard (close.endsWith "라 한다)")
      pure ([(name.dropSuffix "(이하 ").toString], tail)
    else if rest == " 또는 " then do
      let other :: tail :: _ := more | none
      pure ([name, other], tail)
    else pure ([name], rest)
  guard (["이란 ", "란 ", "이라 함은 ", "라 함은 "].any (tail.startsWith ·) ||
    (defaultScope.isSome && (tail.startsWith "은 " || tail.startsWith "는 ") &&
      tail.contains "말한다."))
  return (words, scope)

private def bodies := ["협회", "공제회", "공단", "공사", "재단", "기념사업회", "진흥원", "연구원", "교육원"]

/-- '시ㆍ도'나 '시ㆍ군ㆍ구'를 기관명 중간에서 끊지 않는다. -/
private def committeeStem (s : String) : String :=
  let word := (s.takeEndWhile hangul).toString
  let pre := s.dropSuffix word
  let region := ["시ㆍ군ㆍ", "시ㆍ", "시·군·", "시·"].find? fun r =>
    pre.endsWith r && word.startsWith (if r.length == 2 then "도" else "구")
  region.getD "" ++ word

/-- 두 위원회를 함께 부르는 약칭을 마지막 위원회에만 귀속시키지 않는다. -/
private def jointName? (before : String) : Option String := do
  let [left, right] := before.splitOn "위원회와 " | none
  guard (right.endsWith "위원회" && right.toList.all hangul)
  let first := committeeStem left
  guard (!first.isEmpty)
  return first ++ "위원회와 " ++ right

private def Index.declare (ix : Index) (a : Article) (p : Provision) (defaultScope : Option Scope)
    (declared : Array Registered) :
    Index := Id.run do
  let text := (p.text.replace "“" "\"").replace "”" "\""
  let mut out := ix
  let parsed := definition? a text defaultScope
  if declared.isEmpty then
    -- 미등록 시행본과 시험 조문에서도 원문의 명시적 정의를 읽을 수 있다.
    if let some (words, scope) := parsed then
      for word in words do
        out := out.add { word, kind := .definition, source := p } scope
  else
    -- 한자 병기와 공동 정의는 등록된 이름을 쓴다. 특정 항을 가리키는 등
    -- 해석하지 못한 한정 문구를 법령 전체에 확대하지 않는다.
    let first := text.dropWhile fun c => c.isWhitespace || circled c ||
      c.isDigit || c == '의' || c == '.'
    let scope := (parsed.map Prod.snd) <|>
      (if first.startsWith "본장에서 " then (chapter? a).map Scope.chapter
       else if first.startsWith "\"" || !text.contains "\"" then defaultScope
       else scope? a ((first.toString.splitOn "\"").headD "").trimAscii.toString)
    if let some scope := scope then
      for d in declared do
        if d.installation.isNone then
          out := out.add { word := d.name, kind := .definition, source := p, declaration := some d } scope
  let parts := text.splitOn "(이하 "
  for before in parts, after in parts.drop 1 do
    let region :: alias :: close :: _ := after.splitOn "\"" | continue
    let some scope := scope? a region.trimAscii.toString | continue
    unless close.startsWith "이라 한다)" || close.startsWith "라 한다)" do continue
    -- 한 항에 정식 명칭과 약칭으로 쓴 설치 근거가 함께 있을 수 있다.
    let full := declared.foldl (init := committeeStem before) fun name d =>
      if d.installation.isSome && d.name.length > name.length && before.endsWith d.name
      then d.name else name
    let committeeName := if alias.endsWith "위원회" && full.endsWith "위원회" &&
        full != "위원회" then some ((jointName? before).getD full) else none
    let organizationName := if bodies.contains alias && full.endsWith alias && full != alias &&
        (declared.any (fun d => d.installation.isSome && d.name == full) ||
          close.contains "법인으로 한다.") then some full else none
    out := out.add { word := alias, kind := .alias, source := p, committeeName, organizationName } scope
  return out

/-- 정의는 조문 순서에 독립적이다. 약칭의 적용 시작점은 조회할 때 확인한다. -/
def index (e : Edition) : Index := Id.run do
  let mut ix : Index := {}
  for a in e.articles do
    if a.deleted then continue
    let mut paragraph := 0
    let mut item := none
    let mut letter := ""
    let mut defaultScope := if ["(정의", "의 정의", "용어의 뜻", "(定義"].any (a.heading.contains ·)
      then some Scope.law else none
    for l in a.lines, i in [:a.lines.size] do
      match l.part with
      | .note => continue
      | .body | .paragraph _ =>
        paragraph := match l.part with | .paragraph n => n | _ => 0
        item := none
        letter := ""
      | .item n =>
        item := some n
        letter := ""
      | .subitem s => letter := s ++ "목"
      | .detail _ => pure ()
      if l.text.contains "사용하는 용어" then
        let intro := (l.text.dropWhile fun c => c.isWhitespace || circled c).toString
        defaultScope := scope? a ((intro.splitOn "사용하는 용어").headD "").trimAscii.toString
      unless defaultScope.isSome || l.text.contains "“" || l.text.contains "\"" ||
          l.text.startsWith "본법에서 " || l.text.startsWith "본장에서 " do continue
      let sub := match l.part with | .detail n => letter ++ s!"{n})" | _ => letter
      let p : Provision := ⟨e.code, e.seq, a.number, paragraph, item, i, l.text, sub⟩
      ix := ix.declare a p defaultScope (e.declarationsAt p.label)
  return ix

private def Entry.applies (d : Entry) (a : Article) (paragraph line : Nat) : Bool := Id.run do
  let p := d.term.source
  if d.term.kind == .alias && !(p.number.lt a.number || (p.number == a.number && p.line < line)) then
    return false
  return match d.scope with
    | .law => true
    | .chapter path => chapter? a == some path
    | .article => p.number == a.number
    | .paragraph => p.number == a.number && p.paragraph == paragraph

private def boundary (s : String.Slice) : Bool :=
  s.isEmpty || !wordChar s.front ||
    ["은", "는", "이", "가", "을", "를", "의", "에", "와", "과", "도", "만", "인", "으로", "로",
     "에게", "에게는", "에게도", "에게서", "에만", "에서", "에는", "에도", "에서는", "으로서",
     "로서", "으로부터", "로부터", "이나", "나", "이거나", "이라도", "이라면", "이면", "이란",
     "란", "이었을", "부터", "까지", "으로는", "로는"].contains (s.takeWhile wordChar).toString

/-- 긴 용어 우선, 같은 용어는 좁은 범위 우선. 동순위 정의가 겹치면 추측하지 않는다. -/
private def Index.resolve? (ix : Index) (a : Article) (paragraph line : Nat) (s : String.Slice) :
    Option TermUse := Id.run do
  let mut best := none
  let mut rank := 0
  for d in ix.entries.getD s.front [] do
    let word := d.term.word
    unless s.startsWith word && boundary (s.dropPrefix word) && d.applies a paragraph line do continue
    let priority := match d.scope with
      | .law => 0 | .chapter _ => 1 | .article => 2 | .paragraph => 3
    let r := 4 * word.length + priority
    if r > rank then
      best := some d.term
      rank := r
    else if r == rank then
      best := none
  return best

/-- 완전한 어절과 조사만 인정한다. ‘학교도서관’에서 ‘학교’를 따로 찾지 않는다. -/
def Index.references (ix : Index) (a : Article) (paragraph line : Nat) (text : String)
    (initial : Array TermUse := #[]) : Array TermUse := Id.run do
  let mut hits := initial
  let mut rest := text.toSlice
  while !rest.isEmpty do
    rest := rest.dropWhile fun c => !wordChar c && c != '「' && c != '('
    -- 새 약칭을 선언하는 따옴표 안의 말은 바깥 범위의 약칭을 사용한 것이 아니다.
    if rest.startsWith "(이하 " then
      rest := (rest.dropWhile (· != ')')).drop 1
      continue
    if rest.startsWith "(" then
      rest := rest.drop 1
      continue
    if rest.startsWith "「" then
      rest := (rest.dropWhile (· != '」')).drop 1
      continue
    if rest.isEmpty then break
    if let some t := ix.resolve? a paragraph line rest then
      if (t.source.number != a.number || t.source.line != line) &&
          !hits.any (·.word == t.word) then
        hits := hits.push t
      rest := rest.dropPrefix t.word
    rest := rest.dropWhile wordChar
  return hits

private def namedCommittee? (text : String) : Option String := do
  let before :: _ :: _ := text.splitOn "위원회" | none
  let stem := committeeStem before
  guard !stem.isEmpty
  return stem ++ "위원회"

private def Index.committee (ix : Index) (a : Article) (p : Provision) (name : String) : Committee :=
  if let some t := ix.resolve? a p.paragraph p.line name.toSlice then
    if let some full := t.committeeName then ⟨full, t.source⟩ else ⟨name, p⟩
  else ⟨name, p⟩

def Index.beginArticle (ix : Index) (e : Edition) (a : Article) : Option Committee := do
  let name := namedCommittee? a.heading <|> namedCommittee? a.path
  -- ‘제2장 위원회의 구성과 운영’은 본문에서 선언한 약칭을 쓴다.
  -- 정식 명칭과 일치하는 경우에도 장 제목보다 약칭의 실제 근거 조항을 연결한다.
  if a.heading.contains "위원회" || a.path.contains "위원회" then
    if let some t := ix.resolve? a 0 0 "위원회".toSlice then
      if let some full := t.committeeName then
        if name.isNone || name == some full ||
            (a.path.contains full && name.any (fun n => full.endsWith (" " ++ n))) then
          return ⟨full, t.source⟩
  let some full := name | none
  return ix.committee a ⟨e.code, e.seq, a.number, 0, none, 0, a.heading, ""⟩ full

/-- 단순 통보·의견 조회의 상대방은 다음 항 위원의 소속이 아니다. -/
def Index.advance (ix : Index) (a : Article) (p : Provision) (prior : Option Committee) :
    Option Committee := Id.run do
  let text := p.text
  let some name := namedCommittee? text | return prior
  let start := text.dropWhile fun c => c.isWhitespace || circled c
  if let [before, rest] := text.splitOn "(이하 " then
    if let some both := jointName? before then
      if rest.contains "라 한다)는 각각 위원장" then return some ⟨both, p⟩
  -- 각각의 임명 주체를 따로 정해도 공통 구성 규정의 적용 대상은 유지한다.
  if let some group := prior then
    if group.name.contains "위원회와 " && (group.name.splitOn "와 ").contains name &&
        start.startsWith (name ++ "의 위원") then return prior
  if start.startsWith (name ++ "는") || start.startsWith (name ++ "의 위원") ||
      text.contains (name ++ "를 둔다") || text.contains (name ++ "를 설치") ||
      text.contains (name ++ "(이하 ") then
    return some (ix.committee a p name)
  return prior

private def memberRole (s : String) : Bool :=
  -- 한정어는 직위를 식별할 때만 건너뛰고 비교 키에는 그대로 남긴다.
  let role := ((s.dropPrefix "공무원이 아닌 ").dropPrefix "공무원인 ").toString
  !(role.takeWhile hangul).toString.contains "위원회" && (role.startsWith "위원" ||
    role.startsWith "부위원장" || role.startsWith "위촉위원" || role.startsWith "상임위원" ||
    role.startsWith "비상임위원")

/-- 명시한 위원회와 직위를 분리한다. 직위만 쓰면 소속은 문맥에서 찾는다. -/
def member? (s : String) : Option (Option String × String) := do
  if memberRole s then return (none, s)
  guard (s.contains "위원회")
  let first := s.takeWhile (!·.isWhitespace)
  let name := (first.dropSuffix "의").toString
  let role := (s.dropPrefix first).trimAscii.toString
  guard (name.endsWith "위원회" && memberRole role)
  return (some name, role)

def Index.owner? (ix : Index) (a : Article) (p : Provision) (prior : Option Committee)
    (effect : String) : Option Committee := do
  let (explicit, _) ← member? effect
  let some name := explicit | prior
  if name == "위원회" then
    if let some prior := prior then return prior
    let t ← ix.resolve? a p.paragraph p.line name.toSlice
    return ⟨← t.committeeName, t.source⟩
  return ix.committee a p name

/-- 임원 직위를 열거한 임기 조항에서 기관명과 직위 문구를 분리한다. -/
def officerTerm? (s : String) : Option (Option String × String) := do
  guard (s.contains "의 임기")
  let roles := (s.splitOn "의 임기").headD ""
  let first := (roles.takeWhile (!·.isWhitespace)).toString
  let name := (first.dropSuffix "의").toString
  let named := bodies.any fun body => name.endsWith body
  let list := if named then (roles.dropPrefix first).trimAscii.toString else roles
  let titles := ((list.replace "ㆍ" " ").replace "·" " ").replace " 및 " " "
  guard ((titles.splitOn " ").all fun w =>
    ["임원", "이사장", "이사", "감사", "회장", "사장", "원장", "상임이사", "비상임이사"].contains w)
  return if named then (some name, (s.dropPrefix first).trimAscii.toString) else (none, s)

/-- 단순 언급은 소속 근거가 아니다. 임원 조항에 기관명이 없으면 설치·법인격 조문의
약칭이 적용되고 정식 명칭이 법률명 또는 장 제목과 일치할 때만 연결한다. -/
def Index.officerBody? (ix : Index) (a : Article) (p : Provision) (effect : String) :
    Option Affiliation := do
  let (explicit, _) ← officerTerm? effect
  if let some name := explicit then
    if !bodies.contains name then return ⟨name, p⟩
    let t ← ix.resolve? a p.paragraph p.line name.toSlice
    return ⟨← t.organizationName, t.source⟩
  guard (a.heading.contains "임원" || a.heading.contains "임기")
  let mut candidates := #[]
  for alias in bodies do
    let some t := ix.resolve? a p.paragraph p.line alias.toSlice | continue
    let some full := t.organizationName | continue
    if p.code.title == full ++ "법" || (a.path.splitOn " / ").any (fun level =>
        ((level.splitOn " <").headD level).endsWith ("장 " ++ full)) then
      candidates := candidates.push (⟨full, t.source⟩ : Affiliation)
  guard (candidates.size == 1)
  candidates[0]?

end Terms
end KoreanLaw
