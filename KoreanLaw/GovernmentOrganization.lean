import KoreanLaw.Core

/-! 정부조직법 -/

namespace KoreanLaw.GovernmentOrganization

/-- 제3조제1항 본문. 특별지방행정기관의 설치. -/
abbrev regionalOffice (necessary specialStatute prescribedByDecree : Prop) : Prop :=
  necessary ∧ ¬ specialStatute ∧ prescribedByDecree

/-- 제4조. 부속기관의 설치 요건. -/
abbrev affiliatedOffice (withinCompetence necessary prescribedByDecree : Prop) : Prop :=
  withinCompetence ∧ necessary ∧ prescribedByDecree

/-- 제6조제1항. 위임 또는 위탁받은 사무 일부의 재위임. -/
abbrev redelegation (receivedDuties especiallyNecessary authorizedByLaw
    auxiliaryOrLowerAgency : Prop) : Prop :=
  receivedDuties ∧ especiallyNecessary ∧ authorizedByLaw ∧ auxiliaryOrLowerAgency

/-- 제6조제3항. 법인·단체·그 기관 또는 개인에 대한 사무 위탁. -/
abbrev entrustment (authorizedByLaw directlyAffectsRightsOrDuties
    eligibleRecipient : Prop) : Prop :=
  authorizedByLaw ∧ ¬ directlyAffectsRightsOrDuties ∧ eligibleRecipient

/-- 제7조제5항. 부·처의 장이 국무총리에게 사무 조정을 요청할 수 있는 경우. -/
abbrev requestCoordination (necessaryForEfficiency relatedDutiesOfAnotherAgency : Prop) : Prop :=
  necessaryForEfficiency ∧ relatedDutiesOfAnotherAgency

/-- 제8조제1항. 정원 등에 관한 규정 형식. -/
inductive Instrument where
  | statute | presidentialDecree
  deriving Repr, DecidableEq
def staffingInstrument (political presidentialSecretariat nationalSecurityOffice : Bool) : Instrument :=
  if political && !presidentialSecretariat && !nationalSecurityOffice then .statute
  else .presidentialDecree

/-- 제8조제2항. 정원을 통합하여 정할 수 있는 요건. -/
abbrev pooledStaffing (agencies : Nat) (efficientGivenDuties : Prop) : Prop :=
  2 ≤ agencies ∧ efficientGivenDuties

/-- 제9조. 예산상 조치의 병행. -/
abbrev budgetCondition (establishAgency establishSubordinate increaseStaff
    concurrentBudgetAction : Prop) : Prop :=
  establishAgency ∨ establishSubordinate ∨ increaseStaff → concurrentBudgetAction

/-- 제11조제2항. 대통령이 명령·처분을 중지 또는 취소할 수 있는 경우. -/
abbrev presidentialSuspensionOrCancellation (byPrimeMinisterOrAgencyHead
    consideredIllegal consideredImproper : Prop) : Prop :=
  byPrimeMinisterOrAgencyHead ∧ (consideredIllegal ∨ consideredImproper)

/-- 제12조제2항. 국무회의 의장 유고 시 국무총리의 직무대행. -/
abbrev primeMinisterChairs (chairUnavailable viceChairUnavailable : Prop) : Prop :=
  chairUnavailable ∧ ¬ viceChairUnavailable

/-- 제13조제1항. 국무회의 출석 및 발언. -/
inductive Attendee where
  | coordination | personnel | legislation | foodAndDrug | nationalData
  | intellectualProperty | otherStatutoryOfficial
  deriving Repr, DecidableEq
abbrev maySpeak (_official : Attendee) (necessary : Prop) : Prop := necessary

/-- 제14조제2항. 대통령비서실장. -/
abbrev presidentialSecretariat (chiefs : Nat) (political : Prop) : Prop :=
  chiefs = 1 ∧ political

/-- 제15조제2항. 국가안보실장. -/
abbrev nationalSecurityOffice (chiefs : Nat) (political : Prop) : Prop :=
  chiefs = 1 ∧ political

/-- 제18조제2항. 국무총리가 중앙행정기관의 장의 명령·처분을 중지 또는 취소할 수 있는 경우. -/
abbrev primeMinisterSuspensionOrCancellation (consideredIllegal consideredImproper
    presidentialApproval : Prop) : Prop :=
  (consideredIllegal ∨ consideredImproper) ∧ presidentialApproval

/-- 제19조제1항부터 제3항까지. 부총리의 정수와 겸임. -/
abbrev deputyPrimeMinisters (count : Nat) (cabinetMembers economyMinister
    scienceAndICTMinister : Prop) : Prop :=
  count = 2 ∧ cabinetMembers ∧ economyMinister ∧ scienceAndICTMinister

/-- 제20조제2항·제3항. 국무조정실 실장과 차장. -/
abbrev coordinationOffice (chiefs deputies : Nat) (allPolitical : Prop) : Prop :=
  chiefs = 1 ∧ deputies = 2 ∧ allPolitical

/-- 제21조제2항. 국무총리비서실장. -/
abbrev primeMinisterSecretariat (chiefs : Nat) (political : Prop) : Prop :=
  chiefs = 1 ∧ political

/-- 제22조. 국무총리 유고 시 직무대행. -/
inductive ActingPrimeMinister where
  | economyDeputy | scienceDeputy | presidentialDesignee | cabinetInStatutoryOrder
  deriving Repr, DecidableEq
def actingPrimeMinister (economyAvailable scienceAvailable designated : Bool) : ActingPrimeMinister :=
  if economyAvailable then .economyDeputy
  else if scienceAvailable then .scienceDeputy
  else if designated then .presidentialDesignee
  else .cabinetInStatutoryOrder

/-- 제29조제1항·제2항. 행정각부와 각 부의 차관 정수. -/
inductive Ministry where
  | economy | scienceAndICT | education | foreignAffairs | unification | justice | defense
  | interior | veterans | culture | agriculture | industry | health | climate | labor
  | genderEquality | land | oceans | smallBusiness
  deriving Repr, DecidableEq
def viceMinisters : Ministry → Nat
  | .economy | .scienceAndICT | .foreignAffairs | .culture | .health
  | .climate | .land | .smallBusiness => 2
  | _ => 1

end KoreanLaw.GovernmentOrganization
