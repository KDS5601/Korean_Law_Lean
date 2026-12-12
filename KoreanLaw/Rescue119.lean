import KoreanLaw.Core

/-! 119구조ㆍ구급에 관한 법률 -/

namespace KoreanLaw.Rescue119

/-- 제3조제1항. 신기술 연구·개발과 서비스 질 향상을 위한 시책. -/
abbrev policy (researchAndDevelopment improveService planned implemented : Prop) :=
  researchAndDevelopment ∧ improveService ∧ planned ∧ implemented

/-- 제4조제2항. 구조·구급대원의 요청에 따른 협조 의무. -/
abbrev assist (necessaryRequestInEmergency specialReason mustAssist : Prop) :=
  necessaryRequestInEmergency ∧ ¬ specialReason → mustAssist

/-- 제4조제3항. 발견 시 신고와 구조·악화 방지 노력. -/
abbrev discovery (found notifyWithoutDelay attemptRescueOrPreventDeterioration : Prop) :=
  found → notifyWithoutDelay ∧ attemptRescueOrPreventDeterioration

/-- 제5조. 다른 법률의 특별 규정 유보. -/
abbrev fallback (specialRule applyAct : Prop) := ¬ specialRule → applyAct

/-- 제6조제1항. 구조·구급 기본계획. -/
abbrev nationalPlan (consulted relevantDecree adopted implemented : Prop) :=
  consulted ∧ relevantDecree ∧ adopted ∧ implemented

/-- 제7조제1항. 시·도 집행계획의 수립 주기(년). -/
def regionalPlanYears : Nat := 1

/-- 제11조제1항. 구조·구급대의 통합 편성 및 운영 권한. -/
abbrev integration (mayOrganizeTogether mayOperateTogether : Prop) :=
  mayOrganizeTogether ∧ mayOperateTogether

/-- 제13조제1항·제3항. 위급상황과 대통령령상 비위급상황에 관한 조치. -/
abbrev emergencyResponse (emergency promptDispatch necessaryActivities : Prop) :=
  emergency → promptDispatch ∧ necessaryActivities
abbrev nonEmergency (designatedNonEmergency mayDeclineDispatch : Prop) :=
  designatedNonEmergency → mayDeclineDispatch

/-- 제14조제1항·제2항. 지방자치단체 협력 요청과 응할 의무. -/
abbrev localCooperation (necessary mayAsk requested specialReason mustCooperate : Prop) :=
  (necessary → mayAsk) ∧ (requested ∧ ¬ specialReason → mustCooperate)

/-- 제17조. 인도받은 사람에 대한 보호조치. -/
abbrev care (received deceased necessaryProtection appropriatePostmortemMeasures : Prop) :=
  received → (deceased → appropriatePostmortemMeasures) ∧ (¬ deceased → necessaryProtection)

/-- 제19조제1항·제2항. 보호자가 없을 때의 연락과 연락처 불명 시 통보. -/
abbrev contact (rescuedOrTreated guardianAbsent immediateNotice : Prop) :=
  rescuedOrTreated ∧ guardianAbsent → immediateNotice
abbrev unknownContact (unknown notifyLocalAuthority : Prop) := unknown → notifyLocalAuthority

/-- 제22조제1항. 활동상황의 기록과 보관. -/
abbrev activityLog (record preserve : Prop) := record ∧ preserve

/-- 제28조. 정당한 사유 없는 방해의 징역 또는 벌금 상한. -/
def imprisonmentMaxYears : Nat := 5
def fineMaxWon : Nat := 50000000

end KoreanLaw.Rescue119
