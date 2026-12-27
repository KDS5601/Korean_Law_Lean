import KoreanLaw.Checked

/-! 원문 자료와 문장 구조 분리 및 자동 검사 규칙을 검사한다. -/

open KoreanLaw

private def check (ok : Bool) (message : String) : IO Unit :=
  unless ok do throw (IO.userError message)

namespace Declarations
open AdministrativeAppeals

-- 사건 분류가 주어지면 설치기관과 해당 항이 함께 결정된다.
example : («관할» («기관» := Nat) .«시도지사또는시도의회»).«소속» = .«국민권익위원회» := rfl
example : («관할» (.«자체설치청또는그소속» (.«대통령령지정독립행정청» 11))).«소속» =
    .«제1항행정청» (.«대통령령지정독립행정청» 11) := rfl
example : («관할» (.«공동설립행정청» (some 3))).«소속» = .«시도지사» 3 := rfl
example : («관할» (.«그밖의국가기관장또는그소속» (some 4))).«소속» =
    .«직근상급행정기관» 4 := rfl
example : «소속행정청» False True True := .inr ⟨trivial, trivial⟩
example : ¬«소속행정청» False True False := by simp [«소속행정청»]
example : «구성요건» («행정심판위원회».«중앙행정심판위원회» («기관» := Nat)) 70 1 4 := by
  simp [«구성요건»]
example : ¬«구성요건» («행정심판위원회».«중앙행정심판위원회» («기관» := Nat)) 70 1 5 := by
  simp [«구성요건»]
example : ¬«구성요건» (.«시도» 7) 51 1 0 := by simp [«구성요건», committee]

def checks : IO Unit := do
  let law := edition .administrativeAppeals
  let cs := (law.translate? 6).getD #[]
  let cases : List («처분청구분» Nat × Nat) := [
    (.«자체설치청또는그소속» .«감사원», 1), (.«그밖의국가기관장또는그소속» none, 2),
    (.«시도지사또는시도의회», 2), (.«공동설립행정청» none, 2),
    (.«공동설립행정청» (some 9), 3), (.«시도소속» 8, 3), (.«시군구장또는그소속이나의회» 7, 3),
    (.«그밖의국가기관장또는그소속» (some 5), 4)]
  check (cs.size == 4) "행정심판법 제6조 설치 선언"
  for (subject, n) in cases do
    let d := («관할» subject).«설치근거»
    check (d.citation == s!"제6조제{n}항" && cs[n-1]!.declarations.any fun x =>
      x.name == d.name && x.citation == d.citation && x.installation == some .jurisdiction)
      "행정심판위원회의 관할과 설치 근거"
  let c := ((law.translate? 3).getD #[])[0]!
  check (c.context.terms.any (·.refersTo «정의».«처분») &&
    c.context.terms.any (·.refersTo «정의».«부작위») &&
    c.context.terms.any (·.refersTo «정의».«행정청»)) "제3조에서 제2조의 용어 선언 참조"
  let youth := ((edition .youth).translate? 1).getD #[]
  check (youth[0]!.context.terms.any (·.refersTo Youth.«정의».«청소년») &&
    !youth[0]!.context.terms.any (·.refersTo YouthProtection.«정의».«청소년»)) "법률별 용어 선언 구별"
  check (SchoolLibraries.«설치».«학교도서관진흥위원회».mode == .required &&
    «설치».«소위원회».mode == .optional) "설치와 재량 구분"
  check («설치».«중앙행정심판위원회».wording.contains "제3항제3호에 해당하는 행정청은 제외한다")
    "설치 조항에 딸린 관할 예외 보존"
  let joint := (edition .apartmentManagement).declarationsAt "제71조제1항"
  check (joint.size == 2 && joint.any (·.name == "중앙 공동주택관리 분쟁조정위원회") &&
    joint.any (·.name == "지방 공동주택관리 분쟁조정위원회")) "같은 항에서 중앙과 지방을 구분"
  let education := ((edition .educationOfficials).translate? 59).getD #[]
  check (education[2]!.context.committee.any (·.name == "지방교육전문직원 인사위원회"))
    "제3조의 인사위원회와 제59조의 인사위원회를 구분"
  let housing := ((edition .housingLease).translate? 16).getD #[]
  check (housing[1]!.context.committee.any (·.name == "주택임대차분쟁조정위원회"))
    "같은 항에서 다시 쓰인 조정위원회 약칭보다 정식 명칭을 우선"
  check (PersonalInformation.«정의».«개인정보».wording.contains "다. 가목" &&
    YouthProtection.«정의».«청소년».wording.contains "1월 1일") "정의의 목과 단서 보존"
  let assembly := ((edition .nationalAssembly).translate? 125).getD #[]
  check (!assembly[1]!.context.committee.any (·.name == "청원심사소위원회"))
    "청원심사소위원회가 위원장의 소속을 바꾸지 않음"
  let architecture := ((edition .architecture).translate? 13).getD #[]
  check (architecture[4]!.context.committee.any (·.name == "국가건축정책위원회"))
    "분과위원회를 둘 수 있어도 국가건축정책위원회의 위원 임기 유지"
  check ({ law with seq := 0 }.declarationsAt "제6조제2항").isEmpty "다른 판의 선언을 가져오지 않음"

end Declarations

namespace Synthetic
open KoreanLaw.Consistency

private def impossibleAge (n : Nat) : Prop := 18 ≤ n ∧ n < 18
private def possibleAge (n : Nat) : Prop := 18 ≤ n ∧ n ≤ 18
private def impossibleGuard (n : Nat) (p : Prop) : Prop := n < 5 ∧ n ≥ 6 → p
private def impossibleEffect (p : Prop) : Prop := p → ¬p
private def negated (p q : Prop) : Prop := (p ∧ q) ∧ ¬p
private def alternative (p : Prop) : Prop := p ∨ ¬p
private def independent (m n : Nat) : Prop := m < 3 ∧ n ≥ 3

open Lean Meta in
run_meta do
  for (name, expected) in [(``impossibleAge, true), (``possibleAge, false),
      (``impossibleGuard, true), (``impossibleEffect, true), (``negated, true),
      (``alternative, false), (``independent, false)] do
    let .defnInfo d ← getConstInfo name | throwError "test definition missing"
    let got ← lambdaTelescope d.value fun _ b => Consistency.DefinitionCheck.reason? b
    unless got.isSome == expected do throwError "synthetic check failed for {name}"

private def article (n : Nat) (text : String) (deleted := false) : Article :=
  ⟨⟨n, 0⟩, deleted, "", "", #[⟨.body, text⟩]⟩

private def fixture (code : Code) (articles : Array Article) : Edition :=
  ⟨code, 0, "", "", "", articles, #[]⟩

private def compareTwo (a b : String) : Report :=
  scan [fixture .civil #[article 1 a], fixture .commercial #[article 1 b]]

private def checkTranslationContext : IO Unit := do
  let get (code : Code) (n : Nat) (sub := 0) (i := 0) : IO Clause := do
    let some c := ((edition code).translate? n sub).bind (·[i]?)
      | throw (IO.userError s!"{code.title} {n} 번역 누락")
    return c
  -- 목적 조문보다 뒤에 있는 정의를 적용하고 각 법의 단서를 보존한다.
  for (code, label, exception) in [(Code.youth, "제3조제1호", "다른 법률에서"),
      (.youthProtection, "제2조제1호", "1월 1일")] do
    let c ← get code 1
    check (c.context.terms.any fun t => t.kind == .definition && t.word == "청소년" &&
      t.source.code == code && t.source.seq == (edition code).seq &&
      t.source.label == label && t.source.text.contains exception) s!"{code.title} 청소년 정의"
  let c ← get .schoolLibraries 8
  check (c.context.terms.map (·.word) == #["학교도서관"]) "학교와 학교도서관의 경계"
  let staffing ← get .schoolLibraries 12 0 1
  check (staffing.context.terms.map (·.source.label) ==
    #["제2조제2호", "제2조제4호", "제2조제5호", "제2조제6호"]) "나열된 자격의 정의"
  let privacy ← get .personalInformation 28 2
  check (privacy.context.terms.any fun t => t.kind == .alias && t.word == "가명정보" &&
    t.source.label == "제2조제1호다목") "목에서 선언한 약칭"
  let civil ← get .civil 99 0 1
  check (civil.context.terms.any fun t => t.word == "물건" && t.source.label == "제98조")
    "따옴표가 없는 정의"

  let definition := fun text => { article 2 "" with heading := "제2조(정의)", lines := #[
    ⟨.paragraph 1, "① 이 법에서 사용하는 용어의 뜻은 다음과 같다."⟩,
    ⟨.item ⟨1, 2⟩, "1의2. “보호자”란 " ++ text ++ "를 말한다."⟩] }
  let duty := article 3 "보호자는 기록을 공개하여야 한다."
  let ban := article 4 "보호자는 기록을 공개할 수 없다."
  let first := fixture .civil #[definition "친권자", duty]
  let other := fixture .commercial #[definition "양육자", ban]
  check ((scan [first, other]).pairs == 0) "서로 다르게 정의한 보호자"
  check ((scan [{ first with articles := first.articles.push ban }]).findings.size == 1)
    "같은 정의의 보호자에게 적용되는 의무와 금지"
  let both := fixture .civil #[definition "친권자",
    article 3 "보호자인 경우에는 공개하여야 한다. 다만, 보호자가 부재한 경우에는 그러하지 아니하다."]
  let c := both.translate[1]![0]!
  check (c.condition.isSome && c.exceptWhen.isSome && c.context.terms.size == 1 &&
    c.context.terms[0]!.source.label == "제2조제1항제1호의2") "조건과 단서의 정의 근거"
  let deleted := fixture .civil #[{ definition "친권자" with deleted := true }, duty]
  check (deleted.translate[1]![0]!.context.terms.isEmpty) "삭제된 정의 제외"
  let limited := fixture .civil #[article 1 "센터는 기록을 공개한다.",
    { article 2 "" with lines := #[
      ⟨.paragraph 1, "① 가센터(이하 이 조에서 “센터”라 한다)를 둔다."⟩,
      ⟨.paragraph 2, "② 센터의 장은 기록을 공개한다."⟩] },
    article 3 "센터의 장은 기록을 공개한다."]
  let cs := limited.translate
  check (cs[0]![0]!.context.terms.isEmpty && cs[1]![1]!.context.terms.any (fun t =>
    t.kind == .alias && t.source.label == "제2조제1항") && cs[2]![0]!.context.terms.isEmpty)
    "약칭의 시작점과 이 조에서 한정"
  let localNames := fixture .civil #[
    { article 1 "의견수렴기관(이하 이 장에서 “기관”이라 한다)을 둔다." with path := "제1장 총칙" },
    { article 2 "" with path := "제1장 총칙 / 제1절 운영", lines := #[
      ⟨.paragraph 1, "① 조사기관(이하 이 항에서 “기관”이라 한다)은 다음 각 호를 기록한다."⟩,
      ⟨.item ⟨1, 0⟩, "1. 기관의 명칭"⟩, ⟨.paragraph 2, "② 기관은 기록을 공개한다."⟩] },
    { article 3 "기관은 기록을 공개한다." with path := "제2장 업무" }]
  let cs := localNames.translate
  check (cs[1]![0]!.context.terms.map (·.source.label) == #["제2조제1항"] &&
    cs[1]![1]!.context.terms.any (·.source.label == "제1조") && cs[2]![0]!.context.terms.isEmpty)
    "이 항의 약칭은 소속 호에서 쓰고 다음 항부터는 이 장의 약칭으로 복귀"
  let law := fixture .civil #[article 1 "센터는 기록을 공개한다.",
    article 2 "가센터(이하 “센터”라 한다)를 둔다.", article 3 "센터의 장은 기록을 공개한다.",
    article 4 "나센터(이하 “센터”라 한다)를 둔다.", article 5 "센터의 장은 기록을 공개한다."]
  let cs := law.translate
  check (cs[0]![0]!.context.terms.isEmpty && cs[2]![0]!.context.terms.size == 1 &&
    cs[4]![0]!.context.terms.isEmpty) "약칭을 소급하거나 모호한 약칭을 추측하지 않음"

private def checkOfficerTargets : IO Unit := do
  let offices := "이사장ㆍ이사 및 감사의 임기는 "
  let two := offices ++ "2년으로 한다."
  let three := offices ++ "3년으로 한다."
  let association := edition .firearms
  let fund := edition .correctionsMutual
  let cs := (association.translate? 53).getD #[]
  let ds := (fund.translate? 12).getD #[]
  check (cs[2]!.context.organization.any fun x =>
    x.name == "총포ㆍ화약안전기술협회" && x.source.label == "제48조제1항")
    "장 제목과 협회 설립 조항의 임원 소속"
  check (ds[1]!.context.organization.any fun x =>
    x.name == "교정공제회" && x.source.label == "제2조제1항")
    "공제회법의 법인격 조항으로 임원 소속 확인"
  let amend := fixture .civil #[article 1 ("교정공제회의 " ++ two)]
  check ((scan [fund, amend]).findings.any (fun f => f.kind == .quantity &&
    f.first.number.main == 12 && f.reason.contains "교정공제회")) "같은 공제회 임기의 충돌"
  check (!(scan [association, fund]).findings.any (fun f =>
    f.first.number.main == 53 && f.second.any (·.number.main == 12))) "협회와 공제회 구별"
  check ((compareTwo two three).pairs == 0) "소속을 모르는 임원을 다른 법률에 연결하지 않음"
  let same := { article 1 "" with lines := #[
    ⟨.paragraph 1, "① " ++ two⟩, ⟨.paragraph 2, "② " ++ three⟩] }
  check ((scan [fixture .civil #[same]]).findings.any (·.internal)) "한 조문 안에서 임원 임기 대조"

private def checkCommitteeTargets : IO Unit := do
  let cases : List (Code × Nat × Nat × String) := [
    (.constitution, 114, 3, "중앙선거관리위원회"),
    (.schoolLibraries, 8, 5, "학교도서관진흥위원회"),
    (.internetAddresses, 16, 4, "인터넷주소분쟁조정위원회"),
    (.animalProtection, 53, 5, "동물실험윤리위원회")]
  let mut sources := []
  for (code, n, p, name) in cases do
    -- 동물보호법 제51조의 약칭 선언과 제52조의 별도 위원회도 함께 읽는다.
    let source := fixture code ((edition code).articles.filter fun a =>
      a.number.main == n || (code == .animalProtection && [51, 52].contains a.number.main))
    let cs := (source.translate? n).getD #[]
    check (cs.any fun c => c.original.part == .paragraph p &&
      c.context.committee.any (·.name == name)) s!"번역 단계의 {name} 위원 소속"
    sources := source :: sources
    let other := fixture .civil #[article 1 s!"{name} 위원의 임기는 7년으로 한다."]
    let result := scan [source, other]
    let ref : Ref := ⟨code, ⟨n, 0⟩, p⟩
    let alt : Ref := ⟨.civil, ⟨1, 0⟩, 0⟩
    let (first, second) := if code == .constitution then (alt, ref) else (ref, alt)
    check (result.findings.any fun f => f.kind == .quantity && f.first == first &&
      f.second == some second && f.vertical == (code == .constitution) &&
      f.reason.contains name) s!"{name}의 명시된 위원과 문맥상 위원의 임기 충돌"
  check (scan sources).findings.isEmpty "서로 다른 네 위원회의 위원 임기"
  let councils := ((edition .localAutonomy).translate? 166).getD #[]
  check (councils[0]!.declarations.size == 2 &&
    councils[4]!.context.committee.any (·.name == "지방자치단체중앙분쟁조정위원회") &&
    councils[5]!.context.committee.any (·.name == "지방자치단체지방분쟁조정위원회") &&
    councils[6]!.context.committee.any (fun g => g.source.paragraph == 4 &&
      g.name == "중앙분쟁조정위원회와 지방분쟁조정위원회"))
    "지방자치법 제166조의 두 위원회 설치·임명과 공통 임기"
  for (code, n, name) in [(Code.constructionIndustry, 70, "건설분쟁 조정위원회"),
      (Code.policeOrganization, 20, "시ㆍ도자치경찰위원회")] do
    check (((edition code).translate? n).any fun cs => cs.any fun c =>
      c.effect.startsWith "공무원이 아닌 위원" && c.context.committee.any (·.name == name))
      s!"띄어쓰기나 가운뎃점을 포함하는 {name} 이름 보존"
  let nonOfficials := [(Code.presidentialRecords, 5, "대통령기록관리전문위원회"),
    (Code.retail, 36, "유통분쟁조정위원회")]
  let mut selected := []
  for (code, n, name) in nonOfficials do
    let e := fixture code ((edition code).articles.filter (·.number.main == n))
    let clauses := (e.translate? n).getD #[]
    check (clauses.any fun c => c.original.part == .paragraph 5 &&
      c.context.committee.any (·.name == name)) s!"공무원이 아닌 위원의 소속 {name}"
    selected := e :: selected
    let same := fixture .civil #[article 1 s!"{name} 공무원이 아닌 위원의 임기는 7년으로 한다."]
    let different := fixture .civil #[article 1 s!"{name} 공무원인 위원의 임기는 7년으로 한다."]
    check ((scan [e, same]).findings.size == 1 && (scan [e, different]).findings.isEmpty)
      "같은 위원회에서도 공무원 여부 구분"
  check (scan selected).findings.isEmpty "공무원이 아닌 위원도 서로 다른 위원회면 대조하지 않음"
  let term := "위원의 임기는 3년으로 한다."
  let longer := "위원의 임기는 6년으로 한다."
  let forCommittee (n : Nat) (name text : String) : Article :=
    { article n text with heading := s!"제{n}조({name}의 구성)" }
  let first := forCommittee 1 "가위원회" term
  check ((scan [fixture .civil #[first, forCommittee 2 "나위원회" longer]]).pairs == 0)
    "한 법률 안에서도 소속이 다른 위원은 대조하지 않음"
  check ((scan [fixture .civil #[first], fixture .commercial #[forCommittee 2 "가위원회" longer]]).findings.size == 1)
    "다른 법률이 같은 위원회를 규율하는 경우"
  check ((scan [fixture .civil #[first, forCommittee 2 "가위원회" "위원장의 임기는 6년으로 한다."]]).pairs == 0)
    "같은 위원회의 위원과 위원장 구별"
  let abbreviated := { article 1 "" with lines := #[
    ⟨.paragraph 1, "① 가위원회(이하 “위원회”라 한다)를 둔다."⟩,
    ⟨.paragraph 2, "② 위원회는 나위원회에 결과를 통보한다."⟩,
    ⟨.paragraph 3, "③ 위원회의 " ++ longer⟩] }
  check ((scan [fixture .civil #[abbreviated], fixture .commercial #[first]]).findings.size == 1)
    "약칭으로 가리킨 소속과 통보 상대방 구별"
  check ((compareTwo term longer).pairs == 0) "소속이 불명확한 위원의 조문 간 비교 방지"
  let both := { article 1 "" with lines :=
    #[⟨.paragraph 1, "① " ++ term⟩, ⟨.paragraph 2, "② " ++ longer⟩] }
  check ((scan [fixture .civil #[both]]).findings.any (·.internal)) "같은 조의 위원 임기 충돌"
  let publish := forCommittee 1 "가위원회" "위원은 결과를 공개하여야 한다."
  let forbid := "위원은 결과를 공개할 수 없다."
  check ((scan [fixture .civil #[publish, forCommittee 2 "나위원회" forbid]]).pairs == 0 &&
    (scan [fixture .civil #[publish, forCommittee 2 "가위원회" forbid]]).findings.size == 1)
    "위원의 행위 규칙에도 소속을 적용"

private def checkPriority : IO Unit := do
  check (resolve .statute .presidentialDecree false true == .reviewSecond &&
    resolve .presidentialDecree .statute true false == .reviewFirst &&
    resolve .ministerialRule .presidentialDecree false false == .reviewFirst &&
    resolve .primeMinisterRule .ministerialRule false false == .unresolved)
    "하위 규정만 심사한다. 총리령과 부령은 같은 단계다."
  check (resolve .statute .statute true true == .unresolved &&
    resolve .statute .statute true false == .preferFirst &&
    resolve .statute .statute false true == .preferSecond)
    "같은 단계의 특례는 방향과 근거가 분명한 경우만 우선"
  let permit := "기관은 자료를 열람할 수 있다."
  let ban := "기관은 자료를 열람할 수 없다."
  let constitution := fixture .constitution #[article 1 permit]
  let law := fixture .civil #[article 1 ban]
  for es in [[constitution, law], [law, constitution]] do
    let r := scan es
    check (r.findings.size == 1 && r.findings[0]!.vertical &&
      r.findings[0]!.first.code == .civil && r.findings[0]!.second.any (·.code == .constitution))
      "입력 순서와 관계없이 하위 규정만 위반 검토"
  let exception := fixture .commercial #[article 2 ("「민법」 제1조에도 불구하고 " ++ permit)]
  for es in [[law, exception], [exception, law]] do
    let r := scan es
    check (r.findings.isEmpty && r.preferred.size == 1 &&
      r.preferred[0]!.1.code == .commercial && r.preferred[0]!.2.code == .civil)
      "동일 대상·조건의 명시적 특례는 일반 조문 위반이 아님"
  let above := fixture .constitution #[article 1 ban]
  let lower := fixture .commercial #[article 2 ("「대한민국헌법」 제1조에도 불구하고 " ++ permit)]
  for es in [[lower, above], [above, lower]] do
    let r := scan es
    check (r.preferred.isEmpty && r.findings.size == 1 && r.findings[0]!.vertical &&
      r.findings[0]!.first.code == .commercial) "상위법에 대한 예외 주장만으로 특례를 인정하지 않음"
  let combined := scan [law, exception, above]
  check (combined.preferred.size == 1 && combined.findings.size == 1 &&
    combined.findings[0]!.vertical) "일반법 특례가 상위법 심사를 면제하지 않음"
  let unlisted := scan [law, fixture .commercial #[article 2 permit]]
  check (unlisted.preferred.isEmpty && unlisted.findings.size == 1 &&
    !unlisted.findings[0]!.vertical) "법률명과 등재 순서로 특례를 추정하지 않음"
  let conflict := scan [exception, fixture .civil #[article 1 ("「상법」 제2조에도 불구하고 " ++ ban)]]
  check (conflict.preferred.isEmpty && conflict.findings.size == 1) "서로 지목한 특례의 우선 판단 보류"
  let third := fixture .criminal #[article 1 ban]
  check ((scan [law, exception, third]).preferred.size == 1) "특례를 제3의 법률로 전파하지 않음"
  let missing := scan [exception, fixture .civil #[article 1 ban true]]
  check (missing.priorities.isEmpty && missing.preferred.isEmpty) "삭제 조문 인용 제외"
  let numeric := scan [fixture .civil #[article 3 "심사위원회의 위원 수는 10명 이하로 한다."],
    fixture .commercial #[article 4 "「민법」 제3조에도 불구하고 심사위원회 위원 수는 11명 이상으로 한다."]]
  check (numeric.preferred.size == 1 && numeric.findings.isEmpty) "명시한 수치 특례"
  let ix := Priority.index [edition .civil, edition .commercial, edition .publicProperty]
  let special := Priority.read ix ⟨.publicProperty, ⟨6, 0⟩, 2⟩
    ((edition .publicProperty).find? 6).get!.lines[1]!.text
  check (special.size == 1 && special[0]!.target == some ⟨.civil, ⟨245, 0⟩, 0⟩)
    "공유재산법 제6조제2항의 행정재산 특례와 민법 취득시효 연결"
  let src : Ref := ⟨.commercial, ⟨1, 0⟩, 0⟩
  for citation in ["제162조제7항", "제162조제1항제1호", "제162조제1항 단서", "제162조부터 제165조까지"] do
    check ((Priority.read ix src ("「민법」 " ++ citation ++ "에도 불구하고 " ++ permit)).isEmpty)
      "없는 항·부분 인용·범위를 조 전체로 확대 금지"
  check ((Priority.read ix src "「민법」 제162조제1항에도 불구하고 적용한다.")[0]!.target ==
    some ⟨.civil, ⟨162, 0⟩, 1⟩) "항 번호 보존"
  check (decide (¬ PublicProperty.acquisitivePrescription True True False ∧
    PublicProperty.acquisitivePrescription False True False)) "행정재산일 때만 취득시효 특례"
  check (Commercial.limitationYears false none == 10 && Commercial.limitationYears true none == 5 &&
    Commercial.limitationYears true (some 3) == 3) "일반 채권·상사 채권·단기 시효 구별"

private def checkDrafts : IO Unit := do
  check (decide (LocalAutonomy.localOrdinance True True False False False False ∧
    ¬ LocalAutonomy.localOrdinance True True True False False False ∧
    ¬ LocalAutonomy.localOrdinance True True False True False False ∧
    ¬ LocalAutonomy.localOrdinance True True False False True False ∧
    LocalAutonomy.localOrdinance True True True False True True)) "조례의 사무와 법률 위임"
  check (decide (¬ LocalAutonomy.reservedToOrdinance True False True ∧
    ¬ LocalAutonomy.reservedToOrdinance True True False ∧
    ¬ LocalAutonomy.executiveRule False True ∧ ¬ LocalAutonomy.localLimit True True))
    "조례 위임 사항과 규칙 제정권의 한계"
  check (Review.forceAt ⟨.civil, ⟨379, 0⟩, 0⟩ == .defaultRule &&
    Review.forceAt ⟨.civil, ⟨103, 0⟩, 0⟩ == .mandatory &&
    Review.forceAt ⟨.housingLease, ⟨10, 0⟩, 0⟩ == .protective &&
    Review.forceAt ⟨.housingLease, ⟨4, 0⟩, 1⟩ == .unclassified)
    "임의·강행의 판단은 검토한 조항만 등록"
  check (decide (HousingLease.ineffectiveTerm True True ∧ ¬ HousingLease.ineffectiveTerm True False ∧
    ¬ HousingLease.ineffectiveTerm False True ∧ ¬ Civil.partyAutonomy True True False))
    "임차인에게 불리한 위반 약정 및 임의규정"
  let q := Review.ordinance.answer (some true) |>.answer (some true)
  let .ask _ _ _ _ := q.answer none | throw (IO.userError "미확인 사실은 보류")
  let .result heading _ _ := q.answer (some false) | throw (IO.userError "위임 부재")
  check (heading == "법률 위임 근거 필요") "조례안 검토의 위임 누락 안내"
  check (decide (AdministrativeAppeals.meetingComposition True false 6 5 ∧
    AdministrativeAppeals.meetingComposition True true 6 4 ∧
    ¬ AdministrativeAppeals.meetingComposition True false 6 4 ∧
    ¬ AdministrativeAppeals.meetingSize False 6 ∧ ¬ AdministrativeAppeals.meetingSize True 7 ∧
    AdministrativeAppeals.meetingSize False 8)) "위임 근거가 있는 소규모 회의와 일반 구성"

private def checkBrackets : IO Unit := do
  let boundary := fun (tax : Nat → Nat) (n won left right : Nat) =>
    tax (n - 1) + left == won * 100 && tax n == won * 100 && tax (n + 1) == won * 100 + right
  check (boundary CorporateTax.ordinaryTax100 200000000 20000000 10 20 &&
    boundary CorporateTax.ordinaryTax100 20000000000 3980000000 20 22 &&
    boundary CorporateTax.ordinaryTax100 300000000000 65580000000 22 25 &&
    boundary CorporateTax.specialTax100 20000000000 4000000000 20 22 &&
    boundary CorporateTax.specialTax100 300000000000 65600000000 22 25)
    "법인세법 제55조제1항 두 세율표의 각 경계 1원 전·경계값·1원 후"

def checks : IO Unit := do
  checkPriority
  checkDrafts
  checkBrackets
  checkTranslationContext
  checkOfficerTargets
  checkCommitteeTargets
  let action := "기관은 결과를 공개하여야 한다."
  let ban := "기관은 결과를 공개하여서는 아니 된다."
  let conflict := compareTwo action ban
  check (conflict.findings.size == 1 && !conflict.findings[0]!.internal &&
    conflict.findings[0]!.kind == .action) "다른 법률의 의무와 금지"
  check ((compareTwo "담당자는 열람할 수 있다." "담당자는 열람할 수 없다.").findings.size == 1)
    "명시적 허용과 금지"
  let upper := "심사위원회의 위원 수는 10명 이하로 한다."
  check ((compareTwo upper "심사위원회 위원 수는 11명 이상으로 한다.").findings.size == 1) "수치 충돌"
  check ((compareTwo upper "심사위원회 위원 수는 10명 이상으로 한다.").findings.isEmpty) "등호 경계"
  for (a, b) in [(action, action), (action, "기관은 결과를 공개할 수 있다."),
      (action, "위원은 결과를 공개할 수 없다."), ("필요한 경우에는 " ++ action, ban),
      (action ++ " 다만, 비공개인 경우에는 그러하지 아니하다.", ban),
      (upper, "심사위원회의 직원 수는 11명 이상으로 한다."), (upper, "심사위원회 위원 수는 11회 이상으로 한다."),
      ("대상은 법률로 정한다.", "제1조를 준용한다.")] do
    check (compareTwo a b).findings.isEmpty "다른 적용 문맥 또는 양립 가능한 조건"
  let paragraph : Article := { article 1 "" with lines :=
    #[⟨.paragraph 1, "① " ++ action⟩, ⟨.paragraph 2, "② " ++ ban⟩] }
  let one := scan [fixture .civil #[paragraph, article 2 ban true]]
  check (one.findings.size == 1 && one.findings[0]!.internal &&
    one.findings[0]!.first.paragraph == 1 && one.findings[0]!.second.any (·.paragraph == 2))
    "한 조문 두 항과 삭제 조문 제외"
  for s in ["위원 수는 10명 이상 9명 이하로 한다.",
      "인원이 8명 이상이고 8명 미만인 경우에는 통지한다.",
      "공개인 경우에는 통지한다. 다만, 공개인 경우에는 그러하지 아니하다."] do
    let r := scan [fixture .civil #[article 1 s]]
    check (r.findings.size == 1 && r.findings[0]!.internal) s
  for s in ["위원 수는 10명 이상 10명 이하로 한다.", "인원이 8명 이상 또는 3명 이하인 경우에는 통지한다.",
      "위원 수는 8명 이상 3회 이하로 한다.", "문장을 검토한다. 다른 문장을 읽는다."] do
    check (scan [fixture .civil #[article 1 s]]).findings.isEmpty s
  check (DefinitionCheck.location? "제12조의3제4항. 시험" == some (12, 3, 4)) "가지번호와 항"
  check (definitions.examined > 0) "개별 명제 검사 연결"

end Synthetic

private def checkUnsplit (text : String) (connective sentence : Option String) : IO Unit := do
  let article : Article := ⟨⟨1, 0⟩, false, "", "", #[⟨.body, text⟩]⟩
  let some c := article.clauses[0]? | throw (IO.userError "문장 분리 실패")
  check (c.unsplitConnective? == connective && c.unsplitSentence? == sentence) text

-- 두 문장 각각의 조건과 효과를 해석한 결과가 항 전체의 해석에 모두 들어간다.
example (c a b : Clause) (h : c.sentenceParts = [a, b])
    (ha : a.sentenceMap = none) (hb : b.sentenceMap = none)
    (fact : String → Prop) (result : Ending → String → Prop) :
    c.toProp fact result ↔ a.toProp fact result ∧ b.toProp fact result := by
  have h₁ : a.sentenceParts = [a] := by simp [Clause.sentenceParts, ha]
  have h₂ : b.sentenceParts = [b] := by simp [Clause.sentenceParts, hb]
  simp [Clause.toProp, h, h₁, h₂]

private def checkSentenceMaps : IO Unit := do
  for m in SentenceMap.reviewed do
    let found := (edition m.law).translate.flatten.filter fun c =>
      c.sentenceMap.any fun x => x.citation == m.citation && x.definition == m.definition
    check (found.size == 1)
      s!"{m.law.title} {m.citation} 원문·시행본·정의 대응 재검토"
    check found[0]!.unsplitSentence?.isNone "명제와 대응하는 원문은 한 문장씩 등록"
  check (((edition .administrativeAppeals).translate? 59).any fun rows =>
    (rows[0]!.sentenceParts.map (·.ending)) == [.can, .must])
    "행정심판법 제59조제1항 괄호 안의 정의를 유지하고 시정 요청 권한과 통보 의무 구분"
  let e := edition .constitution
  let some cs := e.translate? 12 | throw (IO.userError "헌법 제12조")
  let c := cs[0]!
  let some m := c.sentenceMap | throw (IO.userError "헌법 제12조제1항 문장 대응")
  check (cs.size == 7 && c.lineIndex == 0 && m.definition == "liberty" &&
    m.citation == "제12조제1항" && c.unsplitSentence?.isNone &&
    c.unsplitConnective?.isNone && c.sentenceParts.map (·.effect) == m.sentences.toList.map (·.text) &&
    m.sentences.map (·.propositions.size) == #[1, 2] &&
    m.sentences[0]!.propositions[0]!.contains "bodilyFreedom" &&
    m.sentences[1]!.propositions[1]!.contains "→ statutoryBasis ∧ dueProcess")
    "헌법 제12조제1항의 두 문장과 세 명제, 처벌 요건은 함께 유지"
  check (cs[2]!.sentenceMap.isNone && cs[2]!.unsplitSentence?.isSome &&
    cs[2]!.unsplitConnective?.isSome && cs[4]!.unsplitSentence?.isSome &&
    cs[6]!.sentenceMap.isNone) "다른 항의 개별 정의가 경고를 지우지 않음"
  check ((e.translate? 23).any fun rows => rows[0]!.sentenceMap.isNone &&
    rows[0]!.unsplitSentence?.isSome) "재산권의 일부 요건과 논리곱만으로는 문장 대응을 추정하지 않음"
  check ((e.translate? 16).any fun rows => rows[0]!.sentenceMap.isSome &&
    rows[0]!.unsplitConnective?.isNone && rows[0]!.sentenceParts[1]!.condition ==
      some "주거에 대한 압수나 수색을 할 때에는") "분리한 둘째 문장의 조건을 별도로 처리"
  let old : Edition := { e with seq := 0 }
  check ((old.translate? 12).any fun rows =>
    rows[0]!.sentenceMap.isNone && rows[0]!.unsplitSentence?.isSome) "이전 시행본의 대응 제외"
  check ((SentenceMap.find? e m.citation (c.effect ++ " 개정한다.")).isNone &&
    (SentenceMap.find? { e with code := .civil } m.citation c.effect).isNone &&
    (SentenceMap.find? e "제12조제2항" c.effect).isNone) "문언·법령·항 일치 확인"

private def checkEdition (code : Code) : IO Unit := do
  let e := edition code
  check (e.code == code && !e.articles.isEmpty) code.title
  check (Code.ofString? code.title == some code) code.title
  let mut prev : Number := ⟨0, 0⟩
  for a in e.articles do
    let n := a.number
    let key := s!"{code.title} {n.label}"
    if n.main == 0 then
      check (e.articles.size == 1 && n.sub == 0 && n.label == "본문" && a.heading == n.label) key
    else
      check (prev.lt n) key
      check (if n.sub == 0 then n.main == prev.main + 1 else n.main == prev.main) key
    check (Number.parse? n.label == some n) key
    check (a.heading.startsWith n.label && !a.lines.isEmpty) key
    check (a.lines.all (fun l => !l.text.isEmpty)) key
    check (a.deleted == a.lines[0]!.text.startsWith "삭제") key
    prev := n
  check (e.addenda.all (fun x => !x.isEmpty)) code.title
  IO.println s!"{code.title}  본문 {e.articles.size}  삭제 표시 {(e.articles.filter (·.deleted)).size}  부칙 {e.addenda.size}"

private def checkGeneralLaws : IO Unit := do
  check ((edition .environmentalPolicy).addenda.any
    (·.contains "별표 연번 235의 근거 법률란을 다음과 같이 한다.\n「환경정책기본법」 제38조"))
    "환경정책기본법 부칙 이미지의 인용 조문"
  check (decide (EnvironmentalPolicy.beneficiaryCharge True True 50 80 50 ∧
    ¬ EnvironmentalPolicy.beneficiaryCharge True True 50 80 51 ∧
    ¬ EnvironmentalPolicy.beneficiaryCharge True True 80 50 51)) "수익자 부담의 두 한도"
  check (decide (FireServices.examBar False True 1 ∧ ¬ FireServices.examBar True False 2 ∧
    ¬ FireServices.reimbursable True False True False)) "소방안전교육사 응시 제한과 비용 지급 제외"
  check (decide (ConstructionIndustry.directWorkRequired 10000000000 10000000001 False False ∧
    ¬ ConstructionIndustry.directWorkRequired 10000000000 10000000000 False False ∧
    ¬ ConstructionIndustry.directWorkRequired 10000000001 10000000002 False False ∧
    ¬ ConstructionIndustry.directWorkRequired 90 100 True True)) "직접시공의 이하ㆍ미만과 예외"
  check (decide (ConstructionIndustry.mediation 120 60 True True True ∧
    ¬ ConstructionIndustry.mediation 121 60 True True True ∧
    ¬ ConstructionIndustry.mediation 61 1 True False True)) "조정안 작성 기간 연장과 의결"
  check (decide (SustainableDevelopment.nationalReview True True False False ∧
    ¬ SustainableDevelopment.nationalReview True False True True ∧
    ¬ SustainableDevelopment.nationalReview False True True False)) "경미한 변경에도 남는 국가위원회 심의"
  check ((article? .youth 52 2).any (·.text.contains "「노동감독관 직무집행법」")) "청소년 기본법 신고처"
  check (decide (Youth.youth 9 ∧ Youth.youth 24 ∧ ¬ Youth.youth 8 ∧ ¬ Youth.youth 25))
    "청소년 기본법의 연령 경계"
  check (decide (Youth.committee 1 30 6 6 ∧ ¬ Youth.committee 1 30 5 7 ∧
    ¬ Youth.committee 1 26 6 5)) "위촉 구분별 5분의 1과 나눗셈 내림 방지"
  check (decide (Agriculture.substituteSurcharge True False True 10000000 ∧
    ¬ Agriculture.substituteSurcharge True True False 10000001 ∧
    ¬ Agriculture.substituteSurcharge True False False 100)) "농식품이용권 전담기관 과징금"
  check ((article? .carbonNeutrality 72 2).any (·.text.contains "평가 결과를 국회에 보고"))
    "기후대응기금 평가 보고"
  check (CarbonNeutrality.fundTransfer 1 == (7 : Rat) / 100) "기금 전입액의 소수 부분 보존"
  check (decide (CarbonNeutrality.transferReport 15 False False True ∧
    ¬ CarbonNeutrality.transferReport 15 True False True ∧
    ¬ CarbonNeutrality.transferReport 16 False False True)) "관리업체 이전 보고 주체와 기한"
  check (decide (MicroEnterprises.qualifies True 9 True ∧ ¬ MicroEnterprises.qualifies True 10 True ∧
    ¬ MicroEnterprises.qualifies True 9 False)) "소상공인 인원과 업종별 기준"
  check (decide (¬ MicroEnterprises.deemed True False False 2026 2026 ∧
    MicroEnterprises.deemed True False False 2026 2027 ∧
    MicroEnterprises.deemed True False False 2026 2029 ∧
    ¬ MicroEnterprises.deemed True False False 2026 2030 ∧
    ¬ MicroEnterprises.deemed True True False 2026 2027)) "소상공인 간주 기간과 합병 예외"
  check (decide (ArtificialIntelligence.passes ⟨60, 31, 16⟩ ∧
    ¬ ArtificialIntelligence.passes ⟨60, 30, 30⟩ ∧
    ¬ ArtificialIntelligence.passes ⟨60, 32, 16⟩)) "국가인공지능전략위원회의 두 과반수"
  check (decide (¬ ArtificialIntelligence.priorNotice True False True False False ∧
    ArtificialIntelligence.priorNotice True False True True False ∧
    ¬ ArtificialIntelligence.syntheticMedia True False False False)) "인공지능 사전고지와 결과물 표시"
  check (decide (DataIndustry.panel 3 1 ∧ ¬ DataIndustry.panel 3 0 ∧ ¬ DataIndustry.panel 4 1))
    "데이터 분쟁조정부 구성"
  check (decide (DataIndustry.recommendation 45 False False none ∧
    ¬ DataIndustry.recommendation 46 True True none ∧
    ¬ DataIndustry.recommendation 46 True False (some 50) ∧
    DataIndustry.recommendation 50 True True (some 50) ∧
    ¬ DataIndustry.recommendation 51 True True (some 50))) "조정안 권고 기한과 통지한 연장 기한"
  check (decide (DataIndustry.deemedRejection none ∧ ¬ DataIndustry.deemedRejection (some 15) ∧
    DataIndustry.deemedRejection (some 16))) "조정안 미응답과 거부 간주"

private def checkRevisions : IO Unit := do
  check ((article? .nationalFinance 70).any (·.text.contains "미래대응기금의 일반회계로의 전출금"))
    "국가재정법 제70조제3항제7호"
  check (decide (NationalFinance.inclusion False True False False False ∧
    NationalFinance.inclusion False False True False False ∧
    ¬ NationalFinance.inclusion False False False True False ∧
    NationalFinance.anyItem70p3 False False False False False False True))
    "예산총계주의 예외 및 기금운용계획 변경"
  check ((article? .healthInsurance 104).any (·.text.contains "직장가입자로 신고한 사용자"))
    "국민건강보험법 제104조제1항제5호"
  check (decide (HealthInsurance.anyItem104p1 False False False False True ∧
    HealthInsurance.surcharge 200 150 20 ∧ ¬ HealthInsurance.surcharge 200 150 21))
    "허위 직장가입 신고와 가산금"
  check ((edition .higherEducation).addenda.any (·.contains "2027학년도 대학수학능력시험 시행일 이후"))
    "고등교육법 응시자격 정지 적용례"
  check (decide (HigherEducation.sanction .serious True 10 ∧
    HigherEducation.sanction .otherDesignated True 1 ∧ HigherEducation.sanction .exempt True 0 ∧
    ¬ HigherEducation.sanction .exempt False 0)) "응시정지 면제 시에도 시험 무효"
  check (decide (¬ HigherEducation.suspended 2026 10 2026 ∧
    HigherEducation.admissionBar True 2026 10 2026 ∧ HigherEducation.suspended 2026 10 2036 ∧
    ¬ HigherEducation.suspended 2026 10 2037)) "시험 연도와 응시정지 기간"

private def checkAdditionalLaws : IO Unit := do
  check (decide (LocalReferendum.eligible 18 True False True True True False ∧
    ¬ LocalReferendum.eligible 17 True True False False False False ∧
    ¬ LocalReferendum.eligible 18 True True False False False True)) "주민투표권과 결격"
  check (decide (LocalReferendum.wins 100 25 20 11 ∧ ¬ LocalReferendum.wins 101 25 20 11 ∧
    ¬ LocalReferendum.wins 100 25 20 10 ∧ LocalReferendum.neither 100 25 10 10))
    "주민투표율 4분의 1과 유효투표수 과반수"
  check (decide (AdministrativeExecution.urgent False True True True ∧
    ¬ AdministrativeExecution.urgent False True True False)) "대집행 절차 생략 요건"
  check (decide (Assembly.filingWindow 48 ∧ Assembly.filingWindow 720 ∧
    ¬ Assembly.filingWindow 47 ∧ ¬ Assembly.filingWindow 721)) "옥외집회 신고 시간"
  check (decide (Juveniles.bound4p1i2 10 ∧ Juveniles.bound4p1i2 13 ∧
    ¬ Juveniles.bound4p1i2 14 ∧ ¬ Juveniles.bound4p1i2 9)) "촉법소년 연령 양쪽 경계"
  check (HousingLease.termMonths none false == 24 && CommercialLease.termMonths none false == 12 &&
    HousingLease.termMonths (some 6) true == 6 && CommercialLease.termMonths (some 6) false == 12 &&
    HousingLease.termMonths (some 30) false == 30) "주택ㆍ상가 임대차와 단기 약정"
  check (decide (HousingLease.opposable True False True 1 ∧
    ¬ HousingLease.opposable True True False 0 ∧ ¬ HousingLease.opposable False True True 1))
    "전입신고의 효력과 주택 인도"
  check (decide (ProvisionalRegistration.voidAgreement True True True True ∧
    ¬ ProvisionalRegistration.voidAgreement True True True False)) "청산기간 후 특약의 예외"
  check (decide (VirtualAssets.amount17p1 4000000000 ∧ ¬ VirtualAssets.amount17p1 4000000001))
    "과징금 억원 단위 환산"
  check (decide (RetirementBenefits.planRequired True 3600 ∧
    ¬ RetirementBenefits.planRequired True 3599 ∧ ¬ RetirementBenefits.planRequired False 3600))
    "계속근로기간 및 4주 평균 주당 15시간"
  check (decide (DisabilityDiscrimination.anyItem4p3 False True ∧
    ¬ DisabilityDiscrimination.anyItem4p3 False False)) "장애인 차별의 정당한 사유"
  check (decide (Cancer.allItems5p2 True True True True True ∧
    ¬ Cancer.allItems5p2 True True True False True ∧ StandardTerms.anyItem6p2 False False True))
    "계획의 필수 사항과 불공정 추정 사유 결합"
  check (decide (SchoolViolence.bullying 2 True False True True False True ∧
    ¬ SchoolViolence.bullying 1 True False True True False True)) "따돌림에 참여한 학생 수"
  check (decide (¬ ElectronicSignature.signatureEffect False True False ∧
    ¬ ElectronicSignature.nonDiscrimination True True)) "전자서명의 효력"
  check (decide (SeriousAccidents.excluded 4 True False ∧ ¬ SeriousAccidents.excluded 5 True False))
    "중대산업재해 적용 제외"

private def checkDeadlinesAndExceptions : IO Unit := do
  check (decide (LocalInitiatives.eligible 18 True True False False False False ∧
    LocalInitiatives.eligible 18 True False True True True False ∧
    ¬ LocalInitiatives.eligible 18 True False True False True False ∧
    ¬ LocalInitiatives.eligible 18 True True False False False True))
    "주민조례청구권의 등록ㆍ영주기간과 결격"
  check (decide (AssemblyTestimony.oathBarred 15 True ∧ AssemblyTestimony.oathBarred 16 False ∧
    ¬ AssemblyTestimony.oathBarred 16 True)) "국회 증인 선서 금지"
  check (decide (EconomicCrimes.middleBand 500000000 5 ∧
    ¬ EconomicCrimes.middleBand 500000000 4 ∧ ¬ EconomicCrimes.middleBand 5000000000 5))
    "재산국외도피 가중처벌의 5억원과 50억원 경계"
  check (FidelityGuarantee.termMonths none == 24 && FidelityGuarantee.termMonths (some 12) == 12 &&
    FidelityGuarantee.termMonths (some 36) == 24) "신원보증의 약정기간 상한"
  check (decide (GuarantorProtection.noticeDue 1 True False ∧
    ¬ GuarantorProtection.noticeDue 2 False False ∧ GuarantorProtection.noticeDue 3 False False ∧
    GuarantorProtection.noticeDue 0 False True)) "보증인 통지의 금융기관 특례와 이행불능의 사전 인지"
  check (InterestLimit.principalCredit 90 100 == 0 && InterestLimit.principalCredit 120 100 == 20)
    "선이자 공제액 중 최고이자액 초과분"
  check (Subcontracting.dueDay none true == 0 && Subcontracting.dueDay (some 40) false == 40 &&
    Subcontracting.dueDay (some 61) false == 60 && Subcontracting.dueDay (some 61) true == 61)
    "하도급 대금 지급기일 미약정과 예외"
  check (decide (BankOfKorea.passes ⟨7, 5, 3⟩ ∧ ¬ BankOfKorea.passes ⟨7, 4, 4⟩ ∧
    ¬ BankOfKorea.passes ⟨7, 6, 3⟩)) "금융통화위원회 일반 의결"
  check (decide (HiringProcedures.covered 30 False False ∧ ¬ HiringProcedures.covered 29 False False ∧
    ¬ HiringProcedures.covered 30 True True)) "채용절차법 적용 범위"
  check (decide (DomesticWorkers.weeklyMinimum 900 False False ∧
    ¬ DomesticWorkers.weeklyMinimum 899 False False ∧ DomesticWorkers.weeklyMinimum 899 True False))
    "가사근로자의 주당 최소근로시간"
  check (decide (WorkersCompensation.dailyBenefit 4 101 (707 / 10) ∧
    ¬ WorkersCompensation.dailyBenefit 3 101 (707 / 10))) "휴업급여 일액과 3일 이내 제외"
  check (decide (MedicalDisputes.decisionInTime 90 0 0 False False ∧
    MedicalDisputes.decisionInTime 120 1 30 True True ∧
    ¬ MedicalDisputes.decisionInTime 121 1 30 True True ∧
    ¬ MedicalDisputes.decisionInTime 100 2 10 True True ∧
    ¬ MedicalDisputes.decisionInTime 100 1 10 True False)) "의료분쟁 조정의 기한ㆍ연장ㆍ통지"
  check (decide (Publishing.ordinarySale 10000 1000 500 ∧
    ¬ Publishing.ordinarySale 10000 1001 0 ∧ ¬ Publishing.ordinarySale 10000 1000 501 ∧
    Publishing.publicSale 10000 1000 0 ∧ ¬ Publishing.publicSale 10000 500 1)) "도서정가제 할인과 이익"
  check ((article? .ventureBusinesses 2 2).any fun a =>
    ["1)", "(1)"].all fun s => a.lines.any fun l => l.part == .detail 1 && l.text.startsWith s)
    "벤처기업 요건의 두 세부 번호 표기"
  check (decide (VentureBusinesses.ventureCriteria True False True False ∧
    ¬ VentureBusinesses.ventureCriteria False True True True ∧
    ¬ VentureBusinesses.ventureCriteria True False False False)) "벤처기업 공통 요건과 대체 요건"
  check (decide (AnimalProtection.reporting True True 10 30 ∧
    ¬ AnimalProtection.reporting True False 11 0 ∧ ¬ AnimalProtection.reporting False True 0 31))
    "등록동물의 분실과 변경 신고 기한"

private def checkAgeRules : IO Unit := do
  check ((edition .childAllowance).addenda.any fun a =>
    a.contains "제21489호" && a.contains "2017년도에 출생한 아동" && a.contains "2029년: 12세")
    "아동수당 연령 특례 부칙"
  check ([2025, 2026, 2027, 2028, 2029, 2030].map ChildAllowance.ageLimit ==
    [none, some 9, some 10, some 11, some 12, some 13]) "아동수당 연도별 지급 연령"
  check (ChildAllowance.ageEligible 2017 1 2026 12 && ChildAllowance.ageEligible 2017 6 2029 12 &&
    !ChildAllowance.ageEligible 2016 12 2026 1 && ChildAllowance.ageEligible 2017 6 2030 5 &&
    !ChildAllowance.ageEligible 2017 6 2030 6 && !ChildAllowance.ageEligible 2026 4 2026 3 &&
    !ChildAllowance.ageEligible 2017 1 2029 13) "2017년생 특례 종료와 생일이 있는 달"
  check (decide (¬ ChildWelfare.child 18 ∧ ChildSexProtection.childOrYouth 18 ∧
    ¬ Games.agePermitted .adultsOnly 18 False ∧ Games.agePermitted .adultsOnly 18 True ∧
    ¬ Games.agePermitted .fifteen 14 False ∧ Games.agePermitted .fifteen 15 False))
    "아동복지법ㆍ아동청소년성보호법ㆍ게임산업법의 서로 다른 연령 기준"

private def checkScopedRules : IO Unit := do
  let care := ((edition .childCareAct).translate? 27).getD #[]
  let health := ((edition .maternalHealth).translate? 1).getD #[]
  check (care[0]!.context.terms.any (·.refersTo ChildCareAct.«정의».«영유아») &&
    !care[0]!.context.terms.any (·.refersTo MaternalHealth.«정의».«영유아») &&
    health[0]!.context.terms.any (·.refersTo MaternalHealth.«정의».«영유아»))
    "영유아보육법과 모자보건법이 정한 영유아의 범위"
  check (decide (ChildCareAct.youngChild 7 True ∧ ¬ChildCareAct.youngChild 7 False ∧
    ¬MaternalHealth.bound2i3 6 ∧ ¬ChildCareAct.youngChild 12 True ∧
    ChildCareAct.nurseryCare 12 False True True True ∧
    ¬ChildCareAct.nurseryCare 13 False True True True)) "용어 정의와 원장의 보육 연장 구분"
  let devices := ((edition .medicalDevices).translate? 5).getD #[]
  let treatment := ((edition .medicalService).translate? 54).getD #[]
  check (devices[4]!.context.committee.any (·.name == "의료기기위원회") &&
    treatment[3]!.context.committee.any (·.name == "신의료기술평가위원회"))
    "의료기기위원회와 신의료기술평가위원회 소속"
  check (decide (MedicalDevices.memberTerm false 0 24 ∧
    MedicalService.memberTerm false 0 36 ∧ MedicalService.memberTerm true 15 15))
    "위원 임기와 재임기간 예외"
  check ((ProsecutionService.correspondingOffice .high).name == "광역공소청" &&
    ProsecutionService.correspondingOffice .family == ProsecutionService.«설치».«지방공소청» &&
    (ProsecutionService.branchOption false).isNone &&
    (ProsecutionService.branchOption true).any (·.mode == .optional)) "공소청의 설치와 지청 재량"
  check (PublicWorkforce.«설치».«공무직위원회».mode == .required &&
    PublicWorkforce.«설치».«실무위원회».mode == .optional &&
    LaborParticipation.«설치».«노사협의회».mode == .qualified) "설치 의무ㆍ재량ㆍ예외"
  let retail := ((edition .largeRetail).translate? 20).getD #[]
  check (retail[5]!.context.committee.any (·.name == "대규모유통업거래 분쟁조정협의회"))
    "짧은 조 제목 대신 제1항에 있는 정식 명칭을 위원 임기에 연결"
  check (decide (LaborParticipation.councilRequired True 30 ∧
    ¬LaborParticipation.councilRequired True 29 ∧ ¬LaborParticipation.councilRequired False 30 ∧
    LaborParticipation.grievanceOfficerRequired 30)) "노사협의회와 고충처리위원의 요건"
  check (Farmland.durationYears false none false false == 3 &&
    Farmland.durationYears true (some 2) false false == 5 &&
    Farmland.durationYears true (some 2) true false == 2 &&
    Farmland.durationYears false (some 2) false true == 2 &&
    Farmland.durationYears true (some 7) false false == 7) "농지 임대차 원칙과 예외"
  check (decide (HousingRedevelopment.approval 9 5 100 9 ∧
    ¬HousingRedevelopment.approval 9 5 100 10 ∧ HousingRedevelopment.approval 9 6 100 10 ∧
    ¬CommunicationsWorks.mayResubcontract 100 50 True ∧
    CommunicationsWorks.mayResubcontract 100 49 True)) "정비사업비 증가와 재하도급 수치 경계"
  check (decide (SmallClaims.lateObjection True false 14 ∧
    ¬SmallClaims.lateObjection True false 15 ∧ SmallClaims.lateObjection True true 30 ∧
    ¬SmallClaims.lateObjection True true 31 ∧
    DisabilityPension.objection True True 91 60 ∧ ¬DisabilityPension.objection True True 91 61))
    "기산점과 예외 기한"
  check (decide (FinancialInnovation.replyInTime 45 15 ∧ ¬FinancialInnovation.replyInTime 45 14 ∧
    LawSchools.admissions 10 4 4 ∧ ¬LawSchools.admissions 10 3 4 ∧
    SchoolSports.competition True True True True ∧
    ¬SchoolSports.competition True True False True)) "회신기간ㆍ입학 비율ㆍ학생선수 예외"
  check (Broadcasting.nominations [0, 0] == none &&
    Broadcasting.nominations [1, 1, 1, 1] == some [2, 2, 1, 1] &&
    Broadcasting.nominations [2, 3, 5] == some [1, 2, 3]) "방송법 추천인 수와 동률 추첨 순서"
  check ((article? .medicalService 88 3).any (fun a =>
    !a.deleted && a.clauses.isEmpty && a.text.contains "제88조의2로 이동") &&
    (article? .employmentServices 24).any (·.deleted)) "조문 이동 기록과 삭제 표시 구분"

private def checkInstitutionsAndTerms : IO Unit := do
  let coast := ((edition .coastGuard).translate? 7).getD #[]
  let rights := ((edition .nationalHumanRights).translate? 7).getD #[]
  check (coast[0]!.context.committee.any (·.name == "해양경찰위원회") &&
    rights[0]!.context.committee.any (·.name == "국가인권위원회"))
    "해양경찰위원회와 국가인권위원회 위원의 소속"
  check (decide (CoastGuard.memberTerm true 11 11 0 ∧ ¬CoastGuard.memberTerm true 36 11 0 ∧
    ¬CoastGuard.memberTerm false 36 0 1 ∧ NationalHumanRights.successor 3 1 ∧
    ¬NationalHumanRights.successor 1 0)) "보궐위원 잔여임기와 결원 후임자의 새 임기"
  check (SeriousCrimeOffice.centralOffice.1 == .interiorMinister &&
    SeriousCrimeOffice.centralOffice.2.mode == .required &&
    (SeriousCrimeOffice.regionalOption true).any (fun (head, office) =>
      head == .investigationChief && office.mode == .optional && office.citation == "제3조제2항") &&
    (SeriousCrimeOffice.regionalOption false).isNone) "중대범죄수사청과 지방수사청의 소속 및 재량"
  check (SchoolEducation.«설치».«학교운영위원회».mode == .required &&
    OccupationalSafety.«설치».«산업안전보건위원회».mode == .required &&
    RegionalHealth.«설치».«보건소».mode == .qualified &&
    RegionalHealth.«설치».«보건지소».mode == .optional) "구성·운영과 추가 설치 예외"
  check (decide (RegionalHealth.healthCenters 1 False False False ∧
    ¬RegionalHealth.healthCenters 2 True True False ∧ RegionalHealth.healthCenters 2 True True True))
    "보건소 추가 설치의 조례 요건"
  check (decide (NewsAgencies.resolution false ⟨9, 6, 4⟩ ∧
    ¬NewsAgencies.resolution true ⟨9, 6, 4⟩ ∧ NewsAgencies.resolution true ⟨9, 6, 6⟩ ∧
    ¬NewsAgencies.resolution false ⟨9, 5, 5⟩ ∧ ¬NewsAgencies.resolution false ⟨9, 6, 3⟩))
    "뉴스통신진흥회 이사회 의결의 재적·출석 구분"
  let income := ((edition .incomeTax).translate? 55).getD #[]
  check (income[0]!.context.terms.any (·.refersTo IncomeTax.«정의».«거주자») &&
    !income[0]!.context.terms.any (·.refersTo InheritanceTax.«정의».«거주자»))
    "소득세법 거주자 선언의 법률별 참조"
  check (decide (¬IncomeTax.resident False 182 ∧ IncomeTax.resident False 183 ∧
    IncomeTax.businessOperator True 0 True ∧ ¬IncomeTax.businessOperator False 184 False))
    "국내 주소와 거소 기간, 사업소득의 결합"

private def checkRatesAndPeriods : IO Unit := do
  let brackets : List (Nat × Nat × Nat × Nat) :=
    [(14_000_000, 840_000, 6, 15), (50_000_000, 6_240_000, 15, 24),
     (88_000_000, 15_360_000, 24, 35), (150_000_000, 37_060_000, 35, 38),
     (300_000_000, 94_060_000, 38, 40), (500_000_000, 174_060_000, 40, 42),
     (1_000_000_000, 384_060_000, 42, 45)]
  for (base, tax, lower, upper) in brackets do
    check (IncomeTax.incomeTax100 (base - 1) == tax * 100 - lower &&
      IncomeTax.incomeTax100 base == tax * 100 &&
      IncomeTax.incomeTax100 (base + 1) == tax * 100 + upper) s!"종합소득세 경계 {base}원"
  check ((article? .incomeTax 55).any (·.text.contains "3억8,406만원") &&
    IncomeTax.earnedDeduction100 500_000_000 == 20_000_000 * 100 &&
    InheritanceTax.inheritanceTax100 3_000_000_001 == 1_040_000_000 * 100 + 50)
    "세율표 기본세액 보존과 근로소득 공제 상한"
  check (ValueAddedTax.taxablePeriod false 6 == some 1 &&
    ValueAddedTax.taxablePeriod false 7 == some 2 &&
    ValueAddedTax.taxablePeriod true 7 == some 1 &&
    (ValueAddedTax.taxablePeriod false 13).isNone) "일반과세자와 간이과세자"
  let granted := LocalCommercialAreas.decisionPeriod 1 15 true true
  check (LocalCommercialAreas.deemedApproval granted false == some 46 &&
    (LocalCommercialAreas.deemedApproval granted true).isNone &&
    (LocalCommercialAreas.decisionPeriod 1 16 true true).isNone &&
    (LocalCommercialAreas.decisionPeriod 1 15 true false).isNone &&
    (LocalCommercialAreas.decisionPeriod 2 10 true true).isNone) "심의기간 연장과 승인 간주일"
  check (decide (PublicHolidays.holiday 5 1 False False False False False False ∧
    ¬PublicHolidays.substitute False True False False ∧
    SchoolEducation.regularEntry 2026 2027 3 1 ∧ SchoolEducation.alternateEntry 2026 2028 ∧
    ¬SchoolEducation.alternateEntry 2026 2027)) "법정 공휴일, 대체공휴일과 취학 연도"
  check (decide (¬RoadTraffic.intoxicated 29 ∧ RoadTraffic.drivingForbidden 30 False False True ∧
    RoadTraffic.intoxicated 31 ∧ ¬RoadTraffic.drivingForbidden 30 False False False))
    "혈중알코올농도 0.030퍼센트와 자전거"
  check (decide (VocationalTraining.hours True False false 420 2100 ∧
    ¬VocationalTraining.hours True False false 421 2100 ∧
    VocationalTraining.hours False True true 480 2400 ∧
    ¬VocationalTraining.hours False True true 480 2401 ∧
    VocationalTraining.forbidden True False False 1320 ∧
    VocationalTraining.forbidden False True False 359 ∧
    ¬VocationalTraining.forbidden False True False 360)) "현장실습 연장 합의와 별도의 야간 금지"

private def checkStatuteBoundaries : IO Unit := do
  check (decide (PoliticalFunds.donorDisclosure True False False 2_999_999 ∧
    PoliticalFunds.donorDisclosure True False False 3_000_000 ∧
    ¬PoliticalFunds.donorDisclosure True False False 3_000_001 ∧
    PoliticalFunds.donorDisclosure True True False 3_000_001))
    "기탁금 1회 300만원 초과와 공개하지 않을 조건"
  check (decide (JudgePay.payday False 20 ∧ JudgePay.payday True 19 ∧
    ¬JudgePay.payday True 20)) "법관 보수 지급일과 공휴일"
  check (decide (SmallTowns.privateTaking True True 99 66 8 4 ∧
    ¬SmallTowns.privateTaking True True 99 65 8 4 ∧
    ¬SmallTowns.privateTaking True True 99 66 9 4 ∧
    SmallTowns.privateTaking False True 99 65 9 4))
    "민간개발사업자의 토지 매입 면적과 토지·건물 소유자 동의 수를 따로 검사"
  check (decide (Checks.presentation True False False False 70 ∧
    ¬Checks.presentation True False False False 71)) "다른 국가·다른 주 수표의 제시기간"
  check (decide (Checks.presentation True False True False 20 ∧
    ¬Checks.presentation True False False True 21)) "유럽주와 지중해 연안국 사이의 동일 주 간주"
  check (decide (ServicePay.creditedLeave 1 11 11 ∧ ServicePay.creditedLeave 2 12 12 ∧
    ¬ServicePay.creditedLeave 2 13 13 ∧ ServicePay.creditedLeave 3 13 13))
    "군인보수법의 자녀별 휴직기간 산입"
  check (decide (¬Conscription.serviceNotice False 29 ∧ Conscription.serviceNotice False 30 ∧
    ¬Conscription.serviceNotice True 6 ∧ Conscription.serviceNotice True 7))
    "병역의무부과 통지서의 송달 기한"
  check (decide (¬Conscription.noticeDeadline False True none 29 ∧
    ¬Conscription.noticeDeadline False False (some 12) 12 ∧
    Conscription.noticeDeadline False True (some 12) 12))
    "불가피한 사유만으로 기한을 바꾸지 않고 대통령령의 별도 기한을 확인"
  check (decide (¬May18Compensation.decision False True 91 ∧
    May18Compensation.decision True True 120 ∧ ¬May18Compensation.decision True True 121))
    "보상심의위원회 결정 기한과 행방불명 특례"
  check (decide (ControlledSubstances.manager False False 3 ∧
    ¬ControlledSubstances.manager False False 4 ∧ ControlledSubstances.manager True False 4))
    "마약류관리자 의무와 향정신성의약품만 취급하는 경우"
  check (decide (¬EducationGrants.effective 20250825 ∧ EducationGrants.effective 20250826 ∧
    EducationGrants.effective 20271231 ∧ ¬EducationGrants.effective 20280101 ∧
    EducationGrants.stateGrant True 20261227 1000 475 ∧
    ¬EducationGrants.stateGrant True 20261227 1000 476 ∧
    EducationGrants.educationTransfer 20261227 1000 50 ∧
    ¬EducationGrants.educationTransfer 20261227 1000 49))
    "무상교육비 전출 조항의 부칙상 유효기간과 1천분의 50"
  check (decide (¬ScienceTalent.reducedHours False True False 8 0 0 ∧
    ¬ScienceTalent.reducedHours True True False 9 2 0 ∧
    ScienceTalent.reducedHours True True False 9 3 0 ∧
    ¬ScienceTalent.reducedHours True True True 8 2 37))
    "연구인력 자녀의 나이 또는 초등학교 학년과 단축기간 상한"
  check (decide (ShipSafety.navigation False True True False True ∧
    ¬ShipSafety.navigation False True False False True ∧
    ShipSafety.navigation False False False True True)) "임시항해검사증서의 1회 항해와 시운전"
  check (decide (RuralCommission.appointedTerm False True 24 5 ∧
    RuralCommission.appointedTerm True True 5 5 ∧ ¬RuralCommission.appointedTerm True True 24 5))
    "농어업ㆍ농어촌특별위원회 보궐 위촉의 잔여기간"
  check (decide (ForestWelfare.composition False 10 6 ∧
    ¬ForestWelfare.composition False 10 7 ∧ ForestWelfare.composition True 10 7))
    "산림복지심의위원회 위촉·추천 인원 대비 특정 성 비율과 위원장 인정 예외"

private def checkAddedDeclarations : IO Unit := do
  check (((edition .vestedProperty).translate? 1).any fun rows =>
    rows[0]!.context.terms.any (·.refersTo VestedProperty.«정의».«귀속재산»))
    "제목 없는 귀속재산처리법 제2조의 정의를 제1조에서도 참조"
  check (((edition .commercialEnactment).translate? 2).any fun rows =>
    rows[0]!.context.terms.any (·.refersTo CommercialEnactment.«정의».«상법») &&
    rows[0]!.context.terms.any (·.refersTo CommercialEnactment.«정의».«구법»))
    "상법시행법 제1조의 상법·구법을 각각 선언"
  let names := ((edition .conscription).declarationsAt "제2조제2항").map (·.name)
  check (names.contains "○○세부터" && names.contains "○○세까지" &&
    ServicePay.«정의».«특별급여».citation == ServicePay.«정의».«기본급여».citation)
    "한 문장에서 서술어를 공유하는 두 정의"
  let pair := (edition .shrinkingAreas).declarationsAt "제9조제1항"
  check (pair.size == 2 && pair.all (·.installation == some .optional) &&
    pair.any (·.name == "시ㆍ군ㆍ구 인구감소지역대응위원회") &&
    pair.any (·.name == "시ㆍ도 인구감소지역대응위원회"))
    "인구감소지역대응위원회의 설치 단위와 조례상 재량"
  check (AnimalHealthInstitutes.«설치».«동물위생시험소».mode == .optional &&
    PublicHealthInstitutes.«설치».«보건환경연구원».mode == .required &&
    PublicHealthInstitutes.«설치».«연구원의 지원».mode == .optional &&
    MilitaryPolice.«설치».«군사경찰단».mode == .qualified)
    "설치 의무·재량과 선택적 설치 구분"
  let notice := ((edition .conscription).translate? 6).getD #[]
  check (notice[1]!.sentenceMap.any fun m =>
    m.definition == "serviceNotice" && m.sentences.map (·.propositions.size) == #[1, 1] &&
    m.sentences[0]!.propositions[0]!.contains "30" &&
    m.sentences[1]!.propositions[0]!.contains "7") "병역법 통지서 송달 원칙과 단서의 문장 대응"

def main : IO Unit := do
  Declarations.checks
  Synthetic.checks
  checkGeneralLaws
  checkRevisions
  checkAdditionalLaws
  checkDeadlinesAndExceptions
  checkAgeRules
  checkScopedRules
  checkInstitutionsAndTerms
  checkRatesAndPeriods
  checkSentenceMaps
  checkStatuteBoundaries
  checkAddedDeclarations
  checkUnsplit "상당한 기간을 둔다." none none
  checkUnsplit "요건은 법률로 정한다." none none
  checkUnsplit "제1조를 준용한다." none none
  checkUnsplit "정당한 사유가 있는 경우에는 기한을 연장할 수 있다." none none
  checkUnsplit "신청한다. 다만, 부득이한 사유가 있는 때에는 그러하지 아니하다." none none
  checkUnsplit "2026. 1. 1.부터 시행한다." none none
  checkUnsplit "명령 등(조례 등을 말한다. 이하 같다)을 검토한다." none none
  checkUnsplit "명령 등(조례 등을 말한다. 이하 같다)을 검토한다. 결과를 알린다." none (some "결과를 알린다.")
  checkUnsplit "서면인 경우에는 사유가 있는 때에는 통지한다." (some "경우에는") none
  checkUnsplit "신청한다. 다만, 기한은 따로 정한다." (some "다만,") (some "다만, 기한은 따로 정한다.")
  checkUnsplit "정당한 사유가 있다. 기한을 연장한다." none (some "기한을 연장한다.")
  check (Code.all.length == 1737 && (Code.all.filter (·.instrument == .statute)).length == 1736 &&
    Code.constitution.instrument == .constitution) "헌법과 법률 수록 수"
  check ((article? .calendarEra 0).any (·.text.contains "서력기원")) "조 번호 없는 단일 본문"
  check (Code.all.eraseDups == Code.all) "중복 법령"
  for c in Code.all do checkEdition c
  check ((article? .youngAdults 3).any (·.text.contains "19세 이상 34세 이하")) "청년기본법 기본 연령"
  check (decide (YoungAdults.ageRule 19 False False ∧ YoungAdults.ageRule 34 False False ∧
    ¬ YoungAdults.ageRule 18 False False ∧ ¬ YoungAdults.ageRule 35 False False)) "청년 연령 경계"
  check (decide (YoungAdults.ageRule 35 True True ∧ ¬ YoungAdults.ageRule 35 True False ∧
    ¬ YoungAdults.ageRule 35 False True)) "다른 법령ㆍ조례의 연령 기준"
  check ((article? .youthProtection 2).any (·.text.contains "19세가 되는 해의 1월 1일")) "청소년 보호법 단서"
  check (decide (YouthProtection.youth 18 False ∧ ¬ YouthProtection.youth 18 True ∧
    ¬ YouthProtection.youth 19 True)) "청소년 보호법 연령 제외"
  check (decide (YoungAdults.items24s4p4 False True False ∧
    ¬ YoungAdults.items8p2 True True True False True True True)) "각 호의 선택과 필수 포함"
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
  check ((article? .taxAllocation 5).any fun a => !a.deleted && a.allParagraphsDeleted &&
    a.lines.size == 3 && a.clauses.isEmpty) "조 제목을 남기고 두 항이 각각 삭제된 경우"
  check ((article? .forestResources 77).any fun a => !a.allParagraphsDeleted &&
    a.clauses.size == 1 && a.clauses[0]!.items.size == 11 &&
    (a.lines.filter fun l => l.part == .item ⟨1, 0⟩).size == 2)
    "산림자원법의 삭제된 제2항 각 호는 원문에 보존하고 제1항에 붙이지 않음"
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
      let moved := a.lines.size == 1 && a.lines[0]!.part == .note && a.lines[0]!.text.contains "로 이동 <"
      check (clauses.isEmpty == (a.deleted || moved || a.allParagraphsDeleted)) key
      let mut items := #[]
      let mut removed := false
      for l in a.lines do
        match l.part with
        | .note => continue
        | .body => removed := false
        | .paragraph _ => removed := (l.text.drop 1).trimAscii.startsWith "삭제"
        | _ =>
          if removed then
            check (l.text.contains ". 삭제 <") s!"{key} 삭제된 항에 남은 항목"
          else
            items := items.push l.text
      check ((clauses.flatMap (·.items)).map (·.text) == items) key
      check (clauses.all fun x => !x.effect.isEmpty && !x.effect.startsWith "삭제") key
