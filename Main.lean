import KoreanLaw.Checked

open KoreanLaw

private def usage : String :=
  "사용법  lake exe law [법령명] [조 번호 | 전문 | 부칙]\n" ++
  "예시    lake exe law 헌법 49\n" ++
  "        lake exe law 형사소송법 제275조의2\n" ++
  "        lake exe law 검색 무죄\n" ++
  "        lake exe law 적용 상법 64\n" ++
  "        lake exe law 오류"

private def failWith (message : String) : IO UInt32 := do
  IO.eprintln s!"{message}\n{usage}"
  return 1

private def summary (e : Edition) : String :=
  let deleted := (e.articles.filter (·.deleted)).size
  s!"{e.code.title} {e.description}\n본문 {e.articles.size}개 조문 (삭제 표시 {deleted}개 포함) · 부칙 {e.addenda.size}개"

private def search (query : String) : IO UInt32 := do
  if query.trimAscii.isEmpty then return ← failWith "검색어가 비어 있습니다."
  let mut hits := 0
  for code in Code.all do
    for a in (edition code).articles do
      if let some line := (a.text.splitOn "\n").find? (·.contains query) then
        IO.println s!"{code.title} {a.number.label}  {line}"
        hits := hits + 1
  IO.println s!"본문 검색 결과 {hits}건 (개정 주석과 삭제 조문 포함)"
  return 0

def main (args : List String) : IO UInt32 := do
  match args with
  | [] =>
    for code in Code.all do IO.println (summary (edition code))
    IO.println s!"\n{usage}"
  | ["검색", query] => return ← search query
  | ["적용", name, key] =>
    let some code := Code.ofString? name | return ← failWith s!"등록되지 않은 법령입니다. {name}"
    let some n := Number.parse? key | return ← failWith "조 번호를 확인하세요."
    let some a := (edition code).find? n.main n.sub | return ← failWith "조문을 찾을 수 없습니다."
    IO.println s!"{code.title} {a.heading} ({code.instrument.label})"
    let here := fun (r : Consistency.Ref) => r.code == code && r.number == n
    let effects := Review.reviewed.filter fun x => here x.basis
    if effects.isEmpty then IO.println "약정과 다른 규정의 효력은 미분류입니다."
    for x in effects do IO.println s!"{x.basis.label} · {x.force.label} · {x.scope}"
    for p in Consistency.checkAll.priorities do
      if here p.source || p.target.any here then
        let other := (p.target.map fun t => " → " ++ t.label).getD ""
        IO.println s!"[{p.kind.label}] {p.source.label}{other} {p.basis}"
    IO.println "특례의 요건과 단서를 확인하세요. 연결 누락이 있을 수 있습니다."
  | ["오류"] =>
    let report := Consistency.checkAll
    IO.println report.summary
    for finding in report.findings do IO.println finding.label
  | name :: rest =>
    let some code := Code.ofString? name | return ← failWith s!"등록되지 않은 법령입니다. {name}"
    let e := edition code
    let result ← match rest with
      | [] => pure (summary e)
      | ["전문"] =>
        if e.preamble.isEmpty then return ← failWith "이 법령에는 별도 전문이 없습니다."
        pure e.preamble
      | ["부칙"] => pure (String.intercalate "\n\n" e.addenda.toList)
      | [key] =>
        let some n := Number.parse? key | return ← failWith "조 번호는 275-2 또는 제275조의2 형식으로 입력하세요."
        let some a := e.find? n.main n.sub | return ← failWith s!"{name} {n.label}를 찾을 수 없습니다."
        pure s!"{code.title} {e.description}\n{a.path}\n\n{a.text}"
      | _ => return ← failWith "인자 수를 확인하세요."
    IO.println s!"{result}\n\n{e.url}"
  return 0
