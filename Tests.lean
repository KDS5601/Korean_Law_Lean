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
  check (Code.all.length == 27) "수록 법령 수"
  check (Code.all.eraseDups == Code.all) "중복 법령"
  for c in Code.all do checkEdition c
  check (!(edition .constitution).preamble.isEmpty) "헌법 전문"
  check ((article? .constitution 130).isSome) "헌법 제130조"
  check ((article? .civil 826 2).isSome) "민법 제826조의2"
  check ((article? .criminalProcedure 275 2).isSome) "형사소송법 제275조의2"
  check ((article? .administrative 7 2).isSome) "행정기본법 제7조의2"
  check ((article? .october27 4).any (·.deleted)) "10ㆍ27법난법 제4조 삭제 표시"
  check ((article? .flightDecember29 15 2).isSome) "여객기참사 특별법 제15조의2"
  check ((edition .pyeongChang2018).addenda.any (·.contains "2019년 3월 31일까지 효력을 가진다"))
    "평창 특별법 부칙 제2조"
  check ((edition .pyeongChang2018).addenda.countP (·.contains "246 | 「2018 평창") == 2)
    "평창 특별법 부칙의 두 표"
  check ((article? .constitution 1 2).isNone) "없는 가지번호"
  check ((article? .administrativeProcedure 5 2).isSome) "행정절차법 제5조의2"
  check ((article? .localTaxes 55).any (·.text.contains "금융회사등")) "지방세기본법 제55조 산식"
  let some civil := article? .civil 119 | throw (IO.userError "민법 제119조")
  let some c := civil.clauses[0]? | throw (IO.userError "각자대리")
  check (c.condition == some "대리인이 수인인 때에는" &&
    c.exceptWhen == some "법률 또는 수권행위에 다른 정한 바가 있는 때에는" &&
    c.effect == "각자가 본인을 대리한다.") "조건과 단서"
  check ((article? .soloEnterprise 3).any fun a => a.clauses.any fun x =>
    x.ending == .deemed && x.exceptWhen.isSome) "간주와 단서"
  check ((article? .civil 131).any fun a => a.clauses.any fun x =>
    x.condition.isNone && x.effect.contains "추인을 거절한 것으로 본다.") "복수 문장 보존"
  for law in Code.all do
    for a in (edition law).articles do
      let clauses := a.clauses
      let key := s!"{law.title} {a.number.label}"
      check (clauses.isEmpty == a.deleted) key
      let items := a.lines.filter fun l => match l.part with
        | .note | .body | .paragraph _ => false
        | _ => true
      check ((clauses.flatMap (·.items)).map (·.text) == items.map (·.text)) key
      check (clauses.all fun x => !x.effect.isEmpty && !x.effect.startsWith "삭제") key
