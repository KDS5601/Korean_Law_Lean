import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국토기본법 -/

namespace KoreanLaw.NationalTerritory

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조제1항. 정의 선언. -/
def «정의».«국토계획» : LegalTerm .nationalTerritory :=
  ⟨"국토계획", "제6조제1항", "이 법에서 \"국토계획\"이란 국토를 이용ㆍ개발 및 보전할 때 미래의 경제적ㆍ사회적 변동에 대응하여 국토가 지향하여야 할 발전 방향을 설정하고 이를 달성하기 위한 계획을 말한다."⟩

/-- 제12조의2제2항. 설치 선언. -/
def «설치».«초광역권계획위원회» : Institution .nationalTerritory :=
  ⟨"초광역권계획위원회", "제12조의2제2항", .required, "초광역권계획 수립주체가 제1항에 따라 초광역권계획을 수립하려는 때에는 초광역권계획의 수립에 관한 협의 및 조정 등을 위하여 초광역권계획위원회를 구성ㆍ운영하여야 한다."⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«국토정책위원회» : Institution .nationalTerritory :=
  ⟨"국토정책위원회", "제26조제1항", .required, "국토계획 및 정책에 관한 중요 사항을 심의하기 위하여 국무총리 소속으로 국토정책위원회를 둔다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .nationalTerritory :=
  ⟨"분과위원회", "제28조제1항", .required, "국토정책위원회의 업무를 효율적으로 수행하기 위하여 대통령령으로 정하는 바에 따라 분야별로 분과위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 지역 특성에 따른 발전과 자립적 경쟁력을 위한 국토 여건 조성. -/
abbrev balancedDevelopment (state localGov distinctRegionalDevelopment autonomousCompetitiveness livingConditions : Prop) : Prop :=
  (state ∨ localGov) → distinctRegionalDevelopment ∧ autonomousCompetitiveness ∧ livingConditions

/-- 제5조제1항. 국토 계획ㆍ사업의 환경 영향 사전 검토. -/
abbrev environment (state localGov makesOrImplementsPlanOrProject considersEnvironmentalPlan priorAssessment minimizesImpact enablesJustice : Prop) : Prop :=
  (state ∨ localGov) ∧ makesOrImplementsPlanOrProject →
    considersEnvironmentalPlan ∧ priorAssessment ∧ minimizesImpact ∧ enablesJustice

/-- 제9조제1항. 국토교통부장관의 국토종합계획 수립. -/
abbrev nationalPlan (landMinister establishesPlan : Prop) : Prop :=
  landMinister → establishesPlan

/-- 제9조제2항. 소관별 계획안 제출 요청에 따를 의무. -/
abbrev drafts (agencyHead governor requested specialReason submitsDraft : Prop) : Prop :=
  (agencyHead ∨ governor) ∧ requested ∧ ¬specialReason → submitsDraft

/-- 제11조제1항. 국토종합계획안의 공청회와 타당한 의견의 반영. -/
abbrev hearing (draftPrepared defenseSecret defenseMinisterRequested held heardPublicAndExperts soundOpinion incorporated : Prop) : Prop :=
  draftPrepared ∧ ¬(defenseSecret ∧ defenseMinisterRequested) →
    held ∧ heardPublicAndExperts ∧ (soundOpinion → incorporated)

/-- 제12조제1항. 국토종합계획 수립ㆍ변경에 앞선 심의와 승인. -/
abbrev approval (newPlan changesFinalPlan councilDeliberated cabinetDeliberated presidentApprovedAfterwards : Prop) : Prop :=
  (newPlan ∨ changesFinalPlan) →
    councilDeliberated ∧ cabinetDeliberated ∧ presidentApprovedAfterwards

/-- 제12조제3항. 국토종합계획의 승인의 수치 요건 ‘30일 이내’. -/
abbrev bound12p3 (days : Nat) : Prop := days ≤ 30

/-- 제15조제1항. 도종합계획의 수립 및 승인된 계획의 변경. -/
abbrev provincialPlan (adopted changesApprovedPlan ministerApproval : Prop) : Prop :=
  (adopted ∨ changesApprovedPlan) → ministerApproval

/-- 제15조제2항. 도종합계획 승인 전의 협의와 심의. -/
abbrev provincialProcedure (intendsToApprove consultedAgencies councilDeliberatedAfterConsultation : Prop) : Prop :=
  intendsToApprove → consultedAgencies ∧ councilDeliberatedAfterConsultation

/-- 제15조제3항. 도종합계획의 승인의 수치 요건 ‘30일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop := days ≤ 30

/-- 제17조의2제1항. 국민 의견 반영 노력. -/
abbrev publicParticipation (formulatingPlanOrPolicy seeksToReflectViews : Prop) : Prop :=
  formulatingPlanOrPolicy → seeksToReflectViews

/-- 제17조의2제2항. 필요시 관련 교육과 홍보. -/
abbrev education (neededForUnderstanding mayEducate mayPublicize : Prop) : Prop :=
  neededForUnderstanding → mayEducate ∧ mayPublicize

/-- 제18조제1항. 실천계획의 수립과 제출. -/
abbrev implementation (centralHead governor reflectedInPolicies reflectedInPlans prepared submittedToMinister : Prop) : Prop :=
  (centralHead ∨ governor) → reflectedInPolicies ∧ reflectedInPlans ∧ prepared ∧ submittedToMinister

/-- 제19조. 국토종합계획의 정비의 주기 중 ‘5년마다’. -/
def intervalYears19 : Nat := 5

/-- 제20조제1항. 계획 간의 조정 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem20p1
    (item1 : Prop) -- 서로 상충되거나 국토종합계획에 부합하지 아니한다고 판단되는 경우
    (item2 : Prop) -- 제19조의3제2항에 따른 국토계획평가 실시 결과 해당 국토계획을 보완ㆍ조정할 필요가 있다고 인정되는 경우
    (item3 : Prop) -- 「환경정책기본법」에 따른 환경계획과의 연계성이 부족하여 상호 보완ㆍ조정할 필요가 있다고 인정되는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 구성 등의 수치 요건 ‘42명 이내’. -/
abbrev bound27p1 (persons : Nat) : Prop := persons ≤ 42

/-- 제27조제4항. 구성 등의 임기 연수. -/
def termYears27p4 : Nat := 2

end KoreanLaw.NationalTerritory
