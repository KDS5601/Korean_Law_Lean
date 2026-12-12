import KoreanLaw.Core

/-! 행정규제기본법 -/

namespace KoreanLaw.AdministrativeRegulation

/-- 제3조제2항. 적용 범위 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem3p2
    (item1 : Prop) -- 국회, 법원, 헌법재판소, 선거관리위원회 및 감사원이 하는 사무
    (item2 : Prop) -- 형사(刑事), 행형(行刑) 및 보안처분에 관한 사무
    (item2a2 : Prop) -- 과징금, 과태료의 부과 및 징수에 관한 사항
    (item3 : Prop) -- 「국가정보원법」에 따른 정보ㆍ보안 업무에 관한 사항
    (item4 : Prop) -- 「병역법」, 「대체역의 편입 및 복무 등에 관한 법률」, 「통합방위법」, 「예비군법」, 「민방위기본법」, 「비상대비에 관한 법률」, 「재난 및 안전관리기본법」 및 「재난관리자원의 관리 등에 관한 법률」에 규정된 징집ㆍ소집ㆍ동원ㆍ훈련에 관한 사항
    (item5 : Prop) -- 군사시설, 군사기밀 보호 및 방위사업에 관한 사항
    (item6 : Prop) -- 조세(租稅)의 종목ㆍ세율ㆍ부과 및 징수에 관한 사항
    : Prop :=
  item1 ∨ item2 ∨ item2a2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조제1항. 규제의 근거와 표현. -/
abbrev legalBasis (statutory understandable specific clear : Prop) : Prop :=
  statutory ∧ understandable ∧ specific ∧ clear

/-- 제4조제3항. 법률에 근거하지 않은 규제의 제한. -/
abbrev restriction (hasLegalBasis restrictsRights imposesDuties : Prop) : Prop :=
  ¬ hasLegalBasis → ¬ restrictsRights ∧ ¬ imposesDuties

/-- 제5조의2제1항. 우선허용ㆍ사후규제 원칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem5a2p1
    (item1 : Prop) -- 규제로 인하여 제한되는 권리나 부과되는 의무는 한정적으로 열거하고 그 밖의 사항은 원칙적으로 허용하는 규정 방식
    (item2 : Prop) -- 서비스와 제품의 인정 요건ㆍ개념 등을 장래의 신기술 발전에 따른 새로운 서비스와 제품도 포섭될 수 있도록 하는 규정 방식
    (item3 : Prop) -- 서비스와 제품에 관한 분류기준을 장래의 신기술 발전에 따른 서비스와 제품도 포섭될 수 있도록 유연하게 정하는 규정 방식
    (item4 : Prop) -- 그 밖에 신기술 서비스ㆍ제품과 관련하여 출시 전에 권리를 제한하거나 의무를 부과하지 아니하고 필요에 따라 출시 후에 권리를 제한하거나 의무를 부과하는 규정 방식
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제2항. 존속기한 또는 재검토기한의 원칙. -/
abbrev duration (minimumNecessary : Prop) (years : Nat) : Prop := minimumNecessary ∧ years ≤ 5

/-- 제8조제3항. 규제의 존속기한 및 재검토기한 명시의 수치 요건 ‘6개월 전까지’. -/
abbrev bound8p3 (months : Nat) : Prop := months ≥ 6

/-- 제8조제5항. 규제의 존속기한 및 재검토기한 명시의 수치 요건 ‘3개월 전까지’. -/
abbrev bound8p5 (months : Nat) : Prop := months ≥ 3

/-- 제11조제1항. 예비심사의 수치 요건 ‘10일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop := days ≤ 10

/-- 제12조제1항. 중요규제 심사기간과 연장. -/
abbrev reviewDeadline (unavoidable commissionDecision : Prop) (days extensions extraDays : Nat) : Prop :=
  days ≤ 45 ∨ (unavoidable ∧ commissionDecision ∧ extensions = 1 ∧
    extraDays ≤ 15 ∧ days ≤ 45 + extraDays)

/-- 제13조제2항. 긴급한 규제의 신설ㆍ강화 심사의 수치 요건 ‘20일 이내’. -/
abbrev bound13p2n1 (days : Nat) : Prop := days ≤ 20

/-- 제13조제2항. 긴급한 규제의 신설ㆍ강화 심사의 수치 요건 ‘60일 이내’. -/
abbrev bound13p2n2 (days : Nat) : Prop := days ≤ 60

/-- 제13조제3항. 긴급한 규제의 신설ㆍ강화 심사의 수치 요건 ‘10일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop := days ≤ 10

/-- 제15조제2항. 재심사의 수치 요건 ‘15일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop := days ≤ 15

/-- 제18조제1항. 기존규제의 심사 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem18p1
    (item1 : Prop) -- 제17조에 따른 정비 요청 및 제17조의2에 따라 제출된 의견을 위원회에서 심사할 필요가 있다고 인정한 경우
    (item2 : Prop) -- 제19조의5에 따른 전략적 규제정비 대상에 대하여 위원회에서 심사할 필요가 있다고 인정한 경우
    (item3 : Prop) -- 그 밖에 위원회가 이해관계인ㆍ전문가 등의 의견을 수렴한 결과 특정한 기존규제에 대한 심사가 필요하다고 인정한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의2제1항. 사후규제영향평가 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem18a2p1
    (item1 : Prop) -- 사회적ㆍ경제적 여건 등의 변화로 인하여 규제 목적과 수단의 적합성에 대한 검토가 필요한 규제
    (item2 : Prop) -- 이해관계인 등으로부터 지속적으로 규제의 적정성에 대한 문제가 제기되는 규제
    (item3 : Prop) -- 그 밖에 위원회가 사후규제영향평가가 필요하다고 인정하는 규제
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의3제2항. 신기술 서비스ㆍ제품 관련 규제의 정비 및 특례 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem19a3p2
    (item1 : Prop) -- 기존 규제를 해당 신기술 서비스ㆍ제품에 적용하는 것이 곤란하거나 맞지 아니한 경우
    (item2 : Prop) -- 해당 신기술 서비스ㆍ제품에 대하여 명확히 규정되어 있지 아니한 경우
    : Prop :=
  item1 ∨ item2

/-- 제19조의4제1항. 신산업 규제정비 기본계획의 수립 및 시행의 주기 중 ‘3년마다’. -/
def intervalYears19a4p1 : Nat := 3

/-- 제19조의4제2항. 신산업 규제정비 기본계획의 수립 및 시행 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems19a4p2
    (item1 : Prop) -- 신산업 분야의 규제정비의 목표와 기본방향
    (item2 : Prop) -- 신산업 분야 육성을 위한 규제정비에 관한 사항
    (item3 : Prop) -- 신산업 분야 규제의 우선허용ㆍ사후규제 방식으로의 전환에 관한 사항
    (item4 : Prop) -- 신산업 분야의 규제정비와 관련하여 관계 중앙행정기관 간 정책 및 업무 협력에 관한 사항
    (item5 : Prop) -- 그 밖에 신산업 분야의 규제정비에 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제25조제1항. 규제개혁위원회의 구성. -/
abbrev membership (members chairs deputies : Nat) : Prop :=
  chairs = 1 ∧ deputies ≤ 5 ∧ 35 ≤ members ∧ members ≤ 50

/-- 제25조제5항. 공무원이 아닌 위원의 임기와 연임. -/
abbrev term (years renewals : Nat) : Prop := years = 2 ∧ renewals ≤ 1

/-- 제27조. 위원의 신분보장 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem27
    (item1 : Prop) -- 금고 이상의 형을 선고받은 경우
    (item2 : Prop) -- 장기간의 심신쇠약으로 직무를 수행할 수 없게 된 경우
    : Prop :=
  item1 ∨ item2

end KoreanLaw.AdministrativeRegulation
