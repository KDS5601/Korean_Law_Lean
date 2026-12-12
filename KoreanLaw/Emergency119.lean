import KoreanLaw.Core

/-! 119긴급신고의 관리 및 운영에 관한 법률 -/

namespace KoreanLaw.Emergency119

/-- 제3조제1항. 국가와 지방자치단체가 마련할 기반. -/
abbrev infrastructure (reception sharing transfer jointResponse : Prop) :=
  reception ∧ sharing ∧ transfer ∧ jointResponse

/-- 제4조. 신속한 대응 요청과 목적 외 신고·거짓 신고의 금지. -/
abbrev mayRequest (emergency expectedEmergency urgentResponseNeeded : Prop) :=
  (emergency ∨ expectedEmergency) ∧ urgentResponseNeeded
abbrev prohibited (otherPurpose falseReport : Prop) := otherPurpose ∨ falseReport

/-- 제5조. 접수 등 업무의 총괄·조정 주체. -/
def coordinator {Office : Type} (responsible fireCommissioner : Office) :=
  responsible = fireCommissioner

/-- 제6조. 다른 법률의 특별 규정 유보. -/
abbrev fallback (specialRule applyAct : Prop) := ¬ specialRule → applyAct

/-- 제7조제1항. 협의회 심의를 거치는 기본계획의 수립 주기(년). -/
def basicPlanYears : Nat := 5

/-- 제8조제1항. 지역별 연간 시행계획 및 통보. -/
abbrev implementation (annual regionSpecific notifiedCommissioner : Prop) :=
  annual ∧ regionSpecific ∧ notifiedCommissioner

/-- 제9조제1항. 긴급신고 처리 업무를 담당하는 소방청장등의 범위. -/
inductive Official where
  | commissioner | regionalChief | stationChief
  deriving Repr, DecidableEq

/-- 제10조제1항. 접수센터 설치·운영 의무 주체. -/
abbrev centerAuthority (o : Official) := o = .commissioner ∨ o = .regionalChief

/-- 제11조제1항. 열거된 개인정보 이용의 목적 제한. -/
abbrev permittedUse (listedInformation receptionDispatchOrJointResponse withinCollectionPurpose : Prop) :=
  listedInformation ∧ receptionDispatchOrJointResponse ∧ withinCollectionPurpose

/-- 제12조제1항. 공동대응·협력 요청을 받은 기관의 장의 의무. -/
abbrev cooperation (requested specialReason mustComply : Prop) :=
  requested ∧ ¬ specialReason → mustComply

/-- 제20조제1항·제2항. 정보통신시스템 평가계획과 결과 통보. -/
abbrev evaluation (annualPlan evaluationConducted resultsNotified : Prop) :=
  annualPlan ∧ evaluationConducted ∧ resultsNotified

/-- 제22조. 정보 및 통계의 관리. -/
abbrev statistics (collect store analyze process manage : Prop) :=
  collect ∧ store ∧ analyze ∧ process ∧ manage

/-- 제24조제1항. 교육·훈련 프로그램의 마련 및 보급. -/
abbrev training (prepared distributed : Prop) := prepared ∧ distributed

/-- 제25조. 서비스 편의성 개선 및 이용을 위한 홍보. -/
abbrev outreach (necessary mustPublicize : Prop) := necessary → mustPublicize

/-- 제26조. 정당한 사유 없는 제11조제2항의 요청 불응에 관한 상한. -/
def imprisonmentMaxYears : Nat := 1
def fineMaxWon : Nat := 10000000

/-- 제27조제1항. 위급상황 거짓 신고의 과태료 상한(원). -/
def falseReportMaxWon : Nat := 5000000

end KoreanLaw.Emergency119
