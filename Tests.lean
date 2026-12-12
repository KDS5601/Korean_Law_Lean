import KoreanLaw

/-! 원문 자료의 누락·중복 및 조문 번호만 검사한다. -/

open KoreanLaw

private def check (ok : Bool) (message : String) : IO Unit :=
  unless ok do throw (IO.userError message)

private def checkEdition (code : Code) : IO Unit := do
  let e := edition code
  check (e.code == code && !e.articles.isEmpty) code.title
  check (Code.ofString? code.title == some code) code.title
  let mut prev : Number := ⟨0, 0⟩
  for a in e.articles do
    let n := a.number
    let key := s!"{code.title} {n.label}"
    check (prev.lt n) key
    check (if n.sub == 0 then n.main == prev.main + 1 else n.main == prev.main) key
    check (Number.parse? n.label == some n) key
    check (a.heading.startsWith n.label && !a.lines.isEmpty) key
    check (a.lines.all (fun l => !l.text.isEmpty)) key
    check (a.deleted == a.lines[0]!.text.startsWith "삭제") key
    prev := n
  check (e.addenda.all (fun x => !x.isEmpty)) code.title
  IO.println s!"{code.title}  본문 {e.articles.size}  삭제 표시 {(e.articles.filter (·.deleted)).size}  부칙 {e.addenda.size}"

def main : IO Unit := do
  check (Code.all.eraseDups == Code.all) "중복 법령"
  for c in Code.all do checkEdition c
  check (!(edition .constitution).preamble.isEmpty) "헌법 전문"
  check ((article? .constitution 130).isSome) "헌법 제130조"
  check ((article? .civil 826 2).isSome) "민법 제826조의2"
  check ((article? .criminalProcedure 275 2).isSome) "형사소송법 제275조의2"
  check ((article? .administrative 7 2).isSome) "행정기본법 제7조의2"
  check ((article? .constitution 1 2).isNone) "없는 가지번호"
