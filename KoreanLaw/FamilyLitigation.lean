import KoreanLaw.Core

/-! 가사소송법 -/

namespace KoreanLaw.FamilyLitigation

/-- 제6조제1항. 가사조사관에게 사실조사를 명할 수 있는 사람. -/
inductive InvestigationOrderBy where
  | presidingJudge | mediationChair | mediationJudge
  deriving Repr, DecidableEq

/-- 제7조제1항. 기일 소환에 따른 출석과 허가를 받은 대리인 출석. -/
abbrev attendance (summoned inPerson legalRepresentative specialCircumstances authorized agentPresent : Prop) : Prop :=
  summoned → inPerson ∨ legalRepresentative ∨ (specialCircumstances ∧ authorized ∧ agentPresent)

/-- 제7조제2항. 변호사가 아닌 대리인·보조인의 사전 허가. -/
abbrev priorPermission (attorney agentOrAssistant permission : Prop) : Prop :=
  ¬ attorney ∧ agentOrAssistant → permission

/-- 제10조. 특정인을 알아볼 수 있는 보도의 금지. -/
abbrev reporting (familyCourtCase identifiable published broadcast : Prop) : Prop :=
  familyCourtCase ∧ identifiable → ¬ (published ∨ broadcast)

/-- 제16조제2항. 소송 절차의 승계의 수치 요건 ‘6개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop := months ≤ 6

/-- 제17조. 가류·나류 사건의 직권조사. -/
abbrev investigation (categoryA categoryB factInquiry necessaryEvidenceInquiry : Prop) : Prop :=
  categoryA ∨ categoryB → factInquiry ∧ necessaryEvidenceInquiry

/-- 제19조제1항. 가정법원 판결에 대한 항소기간. -/
abbrev appealPeriod (beforeService : Prop) (daysSinceService : Nat) : Prop :=
  beforeService ∨ daysSinceService ≤ 14

/-- 제20조. 상고의 수치 요건 ‘14일 이내’. -/
abbrev bound20 (days : Nat) : Prop := days ≤ 14

/-- 제43조제5항. 불복의 수치 요건 ‘14일 이내’. -/
abbrev bound43p5 (days : Nat) : Prop := days ≤ 14

/-- 제45조의3제1항. 성년후견ㆍ한정후견ㆍ특정후견 관련 심판에서의 진술 청취 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem45a3p1
    (item1 : Prop) -- 성년후견 개시의 심판, 한정후견 개시의 심판 및 특정후견의 심판을 하는 경우에는 피성년후견인이 될 사람, 피한정후견인이 될 사람 또는 피특정후견인이 될 사람. 다만, 후견계약이 등기되어 있는 경우에는 피임의후견인과 임의후견인
    (item2 : Prop) -- 성년후견ㆍ한정후견ㆍ특정후견 종료의 심판을 하는 경우에는 피성년후견인과 성년후견인, 피한정후견인과 한정후견인 또는 피특정후견인과 특정후견인
    (item3 : Prop) -- 성년후견인ㆍ한정후견인ㆍ특정후견인의 선임 심판을 하는 경우에는 피성년후견인(피성년후견인이 될 사람을 포함한다)과 성년후견인이 될 사람, 피한정후견인(피한정후견인이 될 사람을 포함한다)과 한정후견인이 될 사람, 피특정후견인(피특정후견인이 될 사람을 포함한다)과 특정후견인이 될 사람
    (item4 : Prop) -- 성년후견감독인ㆍ한정후견감독인ㆍ특정후견감독인의 선임 심판을 하는 경우에는 피성년후견인(피성년후견인이 될 사람을 포함한다)과 성년후견감독인이 될 사람, 피한정후견인(피한정후견인이 될 사람을 포함한다)과 한정후견감독인이 될 사람, 피특정후견인(피특정후견인이 될 사람을 포함한다)과 특정후견감독인이 될 사람
    (item5 : Prop) -- 성년후견인ㆍ한정후견인ㆍ특정후견인의 변경 심판을 하는 경우에는 피성년후견인과 그 변경이 청구된 성년후견인 및 성년후견인이 될 사람, 피한정후견인과 그 변경이 청구된 한정후견인 및 한정후견인이 될 사람, 피특정후견인과 그 변경이 청구된 특정후견인 및 특정후견인이 될 사람
    (item6 : Prop) -- 성년후견감독인ㆍ한정후견감독인ㆍ특정후견감독인의 변경 심판을 하는 경우에는 피성년후견인과 그 변경이 청구된 성년후견감독인 및 성년후견감독인이 될 사람, 피한정후견인과 그 변경이 청구된 한정후견감독인 및 한정후견감독인이 될 사람, 피특정후견인과 그 변경이 청구된 특정후견감독인 및 특정후견감독인이 될 사람
    (item7 : Prop) -- 취소할 수 없는 피성년후견인의 법률행위의 범위 결정과 그 변경 또는 성년후견인ㆍ한정후견인의 대리권의 범위 결정과 그 변경 심판을 하는 경우에는 피성년후견인(피성년후견인이 될 사람을 포함한다) 또는 피한정후견인(피한정후견인이 될 사람을 포함한다)
    (item8 : Prop) -- 성년후견인ㆍ한정후견인이 피성년후견인ㆍ피한정후견인의 신상에 관하여 결정할 수 있는 권한의 범위 결정과 그 변경 또는 피성년후견인ㆍ피한정후견인의 격리에 대한 허가 심판을 하는 경우에는 피성년후견인(피성년후견인이 될 사람을 포함한다) 또는 피한정후견인(피한정후견인이 될 사람을 포함한다)
    (item9 : Prop) -- 피미성년후견인ㆍ피성년후견인ㆍ피한정후견인에 대한 의료행위의 동의에 대한 허가 심판을 하는 경우에는 피미성년후견인(피미성년후견인이 될 사람을 포함한다), 피성년후견인(피성년후견인이 될 사람을 포함한다) 또는 피한정후견인(피한정후견인이 될 사람을 포함한다)
    (item10 : Prop) -- 피한정후견인이 한정후견인의 동의를 받아야 하는 행위의 범위 결정과 그 변경 심판을 하는 경우에는 피한정후견인(피한정후견인이 될 사람을 포함한다)
    (item11 : Prop) -- 한정후견인의 동의를 갈음하는 허가 심판을 하는 경우에는 피한정후견인과 한정후견인
    (item12 : Prop) -- 피미성년후견인, 피성년후견인 또는 피한정후견인이 거주하는 건물이나 그 대지에 대한 매도 등에 대한 허가 심판을 하는 경우에는 피미성년후견인, 피성년후견인 또는 피한정후견인
    (item13 : Prop) -- 특정후견인에게 대리권을 수여하는 심판을 하는 경우에는 피특정후견인(피특정후견인이 될 사람을 포함한다)
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11
    ∨ item12 ∨ item13

/-- 제45조의6제1항. 임의후견 관련 심판에서의 진술 청취 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem45a6p1
    (item1 : Prop) -- 임의후견감독인의 선임 심판을 하는 경우에는 피임의후견인이 될 사람, 임의후견감독인이 될 사람 및 임의후견인이 될 사람
    (item2 : Prop) -- 임의후견감독인의 변경 심판을 하는 경우에는 피임의후견인, 임의후견인, 그 변경이 청구된 임의후견감독인 및 임의후견감독인이 될 사람
    (item3 : Prop) -- 임의후견인의 해임 심판을 하는 경우에는 피임의후견인 및 그 해임이 청구된 임의후견인
    (item4 : Prop) -- 후견계약의 종료에 관한 허가 심판을 하는 경우에는 피임의후견인 및 임의후견인
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조의8제1항. 친생부인의 허가 및 인지의 허가 관련 심판에서의 진술 청취 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem45a8p1
    (item1 : Prop) -- 「민법」 제854조의2에 따른 친생부인의 허가 심판
    (item2 : Prop) -- 「민법」 제855조의2제1항 및 제2항에 따른 인지의 허가 심판
    : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 조정기관의 수치 요건 ‘2명 이상’. -/
abbrev bound52p1 (persons : Nat) : Prop := persons ≥ 2

/-- 제63조의2제1항. 양육비 직접지급명령의 수치 요건 ‘2회 이상’. -/
abbrev bound63a2p1 (times : Nat) : Prop := times ≥ 2

/-- 제63조의2제6항. 양육비 직접지급명령의 수치 요건 ‘1주일 이내’. -/
abbrev bound63a2p6 (weeks : Nat) : Prop := weeks ≤ 1

/-- 제64조제1항. 이행 명령 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem64p1
    (item1 : Prop) -- 금전의 지급 등 재산상의 의무
    (item2 : Prop) -- 유아의 인도 의무
    (item3 : Prop) -- 자녀와의 면접교섭 허용 의무
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조제1항. 특별한 의무 불이행에 대한 제재 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem68p1
    (item1 : Prop) -- 금전의 정기적 지급을 명령받은 사람이 정당한 이유 없이 3기(期) 이상 그 의무를 이행하지 아니한 경우
    (item2 : Prop) -- 유아의 인도를 명령받은 사람이 제67조제1항에 따른 제재를 받고도 30일 이내에 정당한 이유 없이 그 의무를 이행하지 아니한 경우
    (item3 : Prop) -- 양육비의 일시금 지급명령을 받은 사람이 30일 이내에 정당한 사유 없이 그 의무를 이행하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제71조제2항. 비밀누설죄의 수치 요건 ‘2년 이하’. -/
abbrev bound71p2 (years : Nat) : Prop := years ≤ 2

/-- 제72조. 보도 금지 위반죄의 수치 요건 ‘2년 이하’. -/
abbrev bound72 (years : Nat) : Prop := years ≤ 2

/-- 제73조. 재산조회 결과 등의 목적 외 사용죄의 수치 요건 ‘2년 이하’. -/
abbrev bound73 (years : Nat) : Prop := years ≤ 2

end KoreanLaw.FamilyLitigation
