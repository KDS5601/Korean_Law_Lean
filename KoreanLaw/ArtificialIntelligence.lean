import KoreanLaw.Core

/-! 인공지능 발전과 신뢰 기반 조성 등에 관한 기본법 -/

namespace KoreanLaw.ArtificialIntelligence

/-- 제2조제4호. 고영향 인공지능의 영향ㆍ위험 요건과 가목부터 카목까지의 활용 영역 요건. -/
abbrev highImpact (significantImpact risk listedUse : Prop) : Prop :=
  (significantImpact ∨ risk) ∧ listedUse

/-- 제2조제7호. 관련 사업을 하는 자 중 개발ㆍ제공 또는 이를 이용한 제품ㆍ서비스 제공 사업자. -/
abbrev operator (inIndustry developerProvider downstreamProvider : Prop) : Prop :=
  inIndustry ∧ (developerProvider ∨ downstreamProvider)

/-- 제4조. 국외 행위의 적용 요건. 국방ㆍ국가안보 전용이면서 대통령령으로 정한 경우는 제외한다. -/
abbrev overseasScope (domesticMarket domesticUsers solelyDefenseOrSecurity designated : Prop) : Prop :=
  (domesticMarket ∨ domesticUsers) ∧ ¬ (solelyDefenseOrSecurity ∧ designated)

/-- 제5조제1항. 다른 법률에 특별한 규정이 없으면 이 법을 따른다. -/
abbrev defaultRule (specialProvision applies : Prop) : Prop := ¬ specialProvision → applies

/-- 제6조제1항. 인공지능 기본계획 수립 주기. -/
def planIntervalYears : Nat := 3

/-- 제6조제4항. 자료 제출 요청을 받은 기관의 장의 의무. -/
abbrev supplyData (requested specialCircumstances submitted : Prop) : Prop :=
  requested ∧ ¬ specialCircumstances → submitted

/-- 제7조제2항. 국가인공지능전략위원회의 정원, 제4항제4호 위촉위원 과반수, 성별 구성. -/
abbrev committee (chairs deputies total experts : Nat) (singleGender : Prop) : Prop :=
  chairs = 1 ∧ deputies ≤ 3 ∧ chairs + deputies ≤ total ∧ total ≤ 60 ∧
    experts ≤ total ∧ majority experts total ∧ ¬ singleGender

/-- 제7조제7항. 제4항제4호 위촉위원의 임기와 연임 횟수. -/
abbrev expertTerm (years renewals : Nat) : Prop := years = 2 ∧ renewals ≤ 1

/-- 제7조제11항. 개의에는 위원 과반수, 의결에는 출석위원 과반수가 필요하다. -/
abbrev passes (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제9조제1항. 위원 본인ㆍ소속 단체의 직접적 이해관계 또는 가족의 이해관계. -/
abbrev excluded (directInterest organizationInterest familyInterest : Prop) : Prop :=
  directInterest ∨ organizationInterest ∨ familyInterest

/-- 제17조의2제1항. 경제적 이용 곤란과 예산ㆍ이용비용 범위 안의 지원. -/
abbrev assistance (financialDifficulty : Prop) (budget cost subsidy : Nat) : Prop :=
  financialDifficulty ∧ subsidy ≤ budget ∧ subsidy ≤ cost

/-- 제26조제6항. 한국인공지능진흥협회 설립ㆍ지정 인가 사실의 공고. -/
abbrev announceApproval (approved announced : Prop) : Prop := approved → announced

/-- 제30조제3항. 고영향 인공지능 제공자의 사전 검ㆍ인증 노력 의무. -/
abbrev certification (providesHighImpact soughtPriorCertification : Prop) : Prop :=
  providesHighImpact → soughtPriorCertification

/-- 제31조제1항. 고영향 또는 생성형 인공지능 제품ㆍ서비스의 사전고지 원칙.
제4항의 대통령령상 예외 해당 여부는 별도 입력한다. -/
abbrev priorNotice (intendsSupply highImpactUse generativeUse exempt notifiedBefore : Prop) : Prop :=
  intendsSupply ∧ (highImpactUse ∨ generativeUse) ∧ ¬ exempt → notifiedBefore

/-- 제31조제2항. 생성형 인공지능 또는 이를 이용한 제품ㆍ서비스 제공 시 결과물의 표시. -/
abbrev outputLabel (generativeSystem generativeProductOrService exempt labeled : Prop) : Prop :=
  (generativeSystem ∨ generativeProductOrService) ∧ ¬ exempt → labeled

/-- 제31조제3항. 실제와 구분하기 어려운 가상 결과물의 명확한 고지 또는 표시.
예술적ㆍ창의적 표현의 전시ㆍ향유를 저해하지 않는 방식도 허용된다. -/
abbrev syntheticMedia (realisticSyntheticOutput exempt clearNotice clearLabel : Prop) : Prop :=
  realisticSyntheticOutput ∧ ¬ exempt → clearNotice ∨ clearLabel

/-- 제32조제1항ㆍ제2항. 누적 학습 연산량이 대통령령상 기준 이상일 때의 안전성 조치와 결과 제출. -/
abbrev safety (compute threshold : Nat)
    (identified assessed mitigated monitoringAndResponse submitted : Prop) : Prop :=
  threshold ≤ compute → identified ∧ assessed ∧ mitigated ∧ monitoringAndResponse ∧ submitted

/-- 제33조제1항ㆍ제2항. 사업자의 사전 검토와 확인 요청을 받은 장관의 확인. -/
abbrev review (provides priorReview requested ministerConfirmed : Prop) : Prop :=
  (provides → priorReview) ∧ (requested → ministerConfirmed)

/-- 제34조제1항ㆍ제3항. 고영향 인공지능 관련 조치와 다른 법령상 동등한 조치의 이행 간주.
설명 방안은 기술적으로 가능한 범위이며 동등한 조치는 대통령령의 기준을 충족해야 한다. -/
abbrev safeguards (providesHighImpact equivalentByLaw riskManagement explanation userProtection
    humanOversight documented retained otherDecisions : Prop) : Prop :=
  providesHighImpact → equivalentByLaw ∨
    (riskManagement ∧ explanation ∧ userProtection ∧ humanOversight ∧
      documented ∧ retained ∧ otherDecisions)

/-- 제35조제1항. 고영향 인공지능 제품ㆍ서비스 제공자의 사전 기본권 영향평가 노력 의무. -/
abbrev impactAssessment (providesHighImpactProduct effortsToAssessInAdvance : Prop) : Prop :=
  providesHighImpactProduct → effortsToAssessInAdvance

/-- 제35조제2항. 국가기관등이 고영향 제품ㆍ서비스 이용 시 영향평가를 거친 대상을 우선 고려. -/
abbrev procurement (intendsHighImpactUse prioritizedAssessed : Prop) : Prop :=
  intendsHighImpactUse → prioritizedAssessed

/-- 제36조제1항. 국내 주소ㆍ영업소가 모두 없고 대통령령상 기준에 해당하는 사업자의 의무. -/
abbrev domesticAgent (address office meetsCriteria writtenDesignation reported : Prop) : Prop :=
  ¬ (address ∨ office) ∧ meetsCriteria → writtenDesignation ∧ reported

/-- 제36조제2항. 국내대리인 자신의 국내 주소 또는 영업소 요건. -/
abbrev agentLocation (address office : Prop) : Prop := address ∨ office

/-- 제40조제1항. 각 호에 열거된 조항 위반에 대한 조사 개시 사유. -/
abbrev investigation (discovered suspicion reported complaint : Prop) : Prop :=
  discovered ∨ suspicion ∨ reported ∨ complaint

/-- 제41조. 비공무원 위원과 위탁 업무 종사 임직원에 대한 공무원 의제의 범위. -/
abbrev deemedOfficial (nonOfficialMember entrustedStaff : Prop) (article : Nat) : Prop :=
  ((nonOfficialMember ∨ entrustedStaff) ∧ 129 ≤ article ∧ article ≤ 132) ∨
    (entrustedStaff ∧ article = 127)

/-- 제43조제1항. 제31조제1항 고지, 국내대리인 지정 또는 중지ㆍ시정명령 위반 시 과태료 상한(원). -/
abbrev fine (missedNotice missedDesignation disobeyedOrder : Prop) (won : Nat) : Prop :=
  missedNotice ∨ missedDesignation ∨ disobeyedOrder → won ≤ 30000000

end KoreanLaw.ArtificialIntelligence
