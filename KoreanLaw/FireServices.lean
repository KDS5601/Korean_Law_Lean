import KoreanLaw.Core

/-! 소방기본법 -/

namespace KoreanLaw.FireServices

/-- 제2조제3호. 소방대상물의 관계인. -/
abbrev interestedParty (owner manager occupant : Prop) : Prop :=
  owner ∨ manager ∨ occupant

/-- 제6조제1항ㆍ제4항. 소방청의 종합계획과 시ㆍ도 세부계획의 수립 주기. -/
abbrev planning (nationalYears localYears : Nat) : Prop :=
  nationalYears = 5 ∧ localYears = 1

/-- 제7조제1항. 소방의 날. -/
abbrev fireServiceDay (month day : Nat) : Prop := month = 11 ∧ day = 9

/-- 제10조제1항 단서. 수도법에 따라 소화전을 설치하는 일반수도사업자의 의무. -/
abbrev waterSupplier (priorConsultation installed notified maintained : Prop) : Prop :=
  priorConsultation ∧ installed ∧ notified ∧ maintained

/-- 제11조제2항. 소방본부장ㆍ소방서장의 응원 요청 거절 금지. -/
abbrev mutualAid (requested goodCause refused : Prop) : Prop :=
  requested ∧ ¬ goodCause → ¬ refused

/-- 제11조의2제2항. 시ㆍ도지사의 동원 요청 거절 금지. -/
abbrev mobilization (requested goodCause refused : Prop) : Prop :=
  requested ∧ ¬ goodCause → ¬ refused

/-- 제16조제1항. 위급한 상황이 발생하면 신속히 출동시켜 필요한 활동을 하게 한다. -/
abbrev dispatch (fire disaster otherEmergency promptDispatch necessaryAction : Prop) : Prop :=
  fire ∨ disaster ∨ otherEmergency → promptDispatch ∧ necessaryAction

/-- 제16조의2제2항. 소방지원활동은 본래 소방활동에 지장을 주지 않아야 한다. -/
abbrev support (supportActivity interferes : Prop) : Prop :=
  supportActivity → ¬ interferes

/-- 제17조의3. 소방안전교육사의 결격사유. 경과 연수는 금고 이상 실형 집행 종료ㆍ면제 기준. -/
abbrev disqualified (underGuardianship completedOrExemptedSentence : Prop) (elapsedYears : Nat)
    (onProbationForQualifyingSentence qualificationSuspendedOrLost : Prop) : Prop :=
  underGuardianship ∨ (completedOrExemptedSentence ∧ elapsedYears < 2) ∨
    onProbationForQualifyingSentence ∨ qualificationSuspendedOrLost

/-- 제17조의4제2항. 부정행위에 따른 시험 정지ㆍ무효 처분일부터의 응시 제한. -/
abbrev examBar (stopped invalidated : Prop) (elapsedYears : Nat) : Prop :=
  (stopped ∨ invalidated) ∧ elapsedYears < 2

/-- 제19조제1항. 현장 발견 시 지체 없이 통지할 수신처 중 하나. -/
abbrev notification (foundFire foundRescueScene headquarters station authority : Prop) : Prop :=
  foundFire ∨ foundRescueScene → headquarters ∨ station ∨ authority

/-- 제20조제1항. 위급한 상황에서 관계인이 소방대 도착 전 취할 조치. -/
abbrev initialResponse (party emergency beforeArrival rescue extinguish contain : Prop) : Prop :=
  party ∧ emergency ∧ beforeArrival → rescue ∨ extinguish ∨ contain

/-- 제21조제3항. 화재진압ㆍ구조ㆍ구급을 위한 사이렌 출동 시 금지 행위. -/
abbrev rightOfWay (emergencyDispatch siren yielded cutIn blocked otherInterference : Prop) : Prop :=
  emergencyDispatch ∧ siren → yielded ∧ ¬ cutIn ∧ ¬ blocked ∧ ¬ otherInterference

/-- 제21조의2제2항. 소방자동차 전용구역에서의 금지 행위. -/
abbrev zoneViolation (parked blockedAccess otherObstruction : Prop) : Prop :=
  parked ∨ blockedAccess ∨ otherObstruction

/-- 제23조제2항. 경찰공무원이 소방활동구역 출입제한 조치를 할 수 있는 조건. -/
abbrev policeMayRestrict (crewPresent commanderRequested : Prop) : Prop :=
  ¬ crewPresent ∨ commanderRequested

/-- 제24조제3항. 명령에 따라 활동한 사람의 비용 지급 대상과 세 가지 제외 사유. -/
abbrev reimbursable (servedUnderOrder party causedIntentionallyOrNegligently tookGoods : Prop) : Prop :=
  servedUnderOrder ∧ ¬ (party ∨ causedIntentionallyOrNegligently ∨ tookGoods)

/-- 제25조제4항. 견인차량ㆍ인력 등의 지원 요청에 대한 협조 의무. -/
abbrev towing (requested goodCause cooperated : Prop) : Prop :=
  requested ∧ ¬ goodCause → cooperated

/-- 제28조. 정당한 사유 단서는 사용 및 효용 침해에 붙고 정당한 사용 방해에는 붙지 않는다. -/
abbrev equipmentViolation (used impaired goodCause obstructedLawfulUse : Prop) : Prop :=
  ((used ∨ impaired) ∧ ¬ goodCause) ∨ obstructedLawfulUse

/-- 제40조의2제1항. 안전원장이 매년 거칠 교육계획 절차. -/
abbrev annualTraining (surveyed planned approved : Prop) : Prop := surveyed ∧ planned ∧ approved

/-- 제44조의2제1항. 원장 1명이 이사 정원에 포함된다. -/
abbrev officers (presidents directors auditors : Nat) : Prop :=
  presidents = 1 ∧ presidents ≤ directors ∧ directors ≤ 9 ∧ auditors = 1

/-- 제49조의2제2항. 손실보상 청구권을 행사하지 않은 기간의 두 시효 기준. -/
abbrev limitation (yearsSinceKnowledge yearsSinceLoss : Nat) : Prop :=
  3 ≤ yearsSinceKnowledge ∨ 5 ≤ yearsSinceLoss

/-- 제55조. 업무상 위반에 대한 양벌규정 중 법인ㆍ개인에 대한 벌금형과 면책 단서. -/
abbrev employerFine (violationInBusiness dueCare supervision fined : Prop) : Prop :=
  violationInBusiness ∧ ¬ (dueCare ∧ supervision) → fined

/-- 제56조제3항. 소방자동차 전용구역 방해에 대한 과태료 상한(원). -/
abbrev zoneFine (parked blockedAccess otherObstruction : Prop) (won : Nat) : Prop :=
  zoneViolation parked blockedAccess otherObstruction → won ≤ 1000000

/-- 제57조제1항. 제19조제2항의 신고 누락으로 출동하게 한 경우 과태료 상한(원). -/
abbrev falseAlarmFine (omissionCausedDispatch : Prop) (won : Nat) : Prop :=
  omissionCausedDispatch → won ≤ 200000

end KoreanLaw.FireServices
