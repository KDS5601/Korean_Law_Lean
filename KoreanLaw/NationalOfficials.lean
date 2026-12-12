import KoreanLaw.Core

/-! 국가공무원법 -/

namespace KoreanLaw.NationalOfficials

/-- 제29조제1항 본문. 신규임용 시 통상 시보 기간의 개월 수. -/
inductive EntryGrade where
  | fifth | sixthOrLower
  deriving Repr, DecidableEq
def probationMonths : EntryGrade → Nat
  | .fifth => 12
  | .sixthOrLower => 6

/-- 제29조제2항. 시보 임용 기간 불산입. -/
abbrev excludedFromProbation (leave relievedOfPosition suspended payCut : Prop) : Prop :=
  leave ∨ relievedOfPosition ∨ suspended ∨ payCut

/-- 제33조제1호·제2호. 성년후견과 미복권 파산에 따른 결격사유. -/
abbrev guardianshipOrBankruptcy (underGuardianship bankrupt rehabilitated : Prop) : Prop :=
  underGuardianship ∨ (bankrupt ∧ ¬ rehabilitated)

/-- 제33조제7호·제8호. 파면과 해임에 따른 결격기간. -/
abbrev disciplinaryBar (dismissal : Bool) (elapsedYears : Nat) : Prop :=
  elapsedYears < (if dismissal then 5 else 3)

/-- 제55조. 소속 기관장 앞에서의 선서 시기. -/
abbrev oathTiming (atInauguration unavoidable afterInauguration : Prop) : Prop :=
  atInauguration ∨ (unavoidable ∧ afterInauguration)

/-- 제56조. 성실 의무. -/
abbrev diligence (lawAbiding faithfulPerformance : Prop) : Prop :=
  lawAbiding ∧ faithfulPerformance

/-- 제57조. 소속 상관의 직무상 명령에 대한 복종의 의무. -/
abbrev obedience (onDuty officialOrderBySuperior obeyed : Prop) : Prop :=
  onDuty ∧ officialOrderBySuperior → obeyed

/-- 제58조제2항. 수사기관의 구속 전 소속 기관장 통보. -/
abbrev priorNoticeRequired (intendsDetention caughtInAct : Prop) : Prop :=
  intendsDetention ∧ ¬ caughtInAct

/-- 제59조. 친절하고 공정한 직무 수행. -/
abbrev service (courteous fair : Prop) : Prop := courteous ∧ fair

/-- 제59조의2제1항·제2항. 종교차별 금지와 명령에 따르지 않을 수 있는 경우. -/
abbrev religiousNeutrality (religiousDiscrimination : Prop) : Prop :=
  ¬ religiousDiscrimination
abbrev mayDeclineOrder (officialOrderOfSuperior violatesNeutrality : Prop) : Prop :=
  officialOrderOfSuperior ∧ violatesNeutrality

/-- 제60조. 재직 중 및 퇴직 후 비밀 엄수. -/
abbrev confidentiality (learnedOnDuty serving retired keptSecret : Prop) : Prop :=
  learnedOnDuty ∧ (serving ∨ retired) → keptSecret

/-- 제61조제1항·제2항. 직무 관련 금품 및 상하 관계의 증여 금지. -/
abbrev integrity (dutyRelated gaveOrReceivedRewardGiftOrHospitality
    giftToSuperior giftFromSubordinate : Prop) : Prop :=
  ¬ (dutyRelated ∧ gaveOrReceivedRewardGiftOrHospitality) ∧
    ¬ giftToSuperior ∧ ¬ giftFromSubordinate

/-- 제62조. 외국 정부로부터 영예 또는 증여를 받는 경우. -/
abbrev foreignHonorOrGift (foreignHonor foreignGift presidentialPermission : Prop) : Prop :=
  foreignHonor ∨ foreignGift → presidentialPermission

/-- 제63조. 품위 유지의 의무. -/
abbrev dignity (conductDamagingDignity : Prop) : Prop := ¬ conductDamagingDignity

/-- 제64조제1항. 영리 업무와 겸직 제한. -/
abbrev outsideWork (forProfit additionalPosition agencyHeadPermission : Prop) : Prop :=
  ¬ forProfit ∧ (additionalPosition → agencyHeadPermission)

/-- 제66조제1항. 노동운동·공무 외의 집단행위 금지와 예외. -/
abbrev collectiveAction (manualLabor laborMovement otherNonOfficialAction : Prop) : Prop :=
  ¬ manualLabor → ¬ (laborMovement ∨ otherNonOfficialAction)

/-- 제74조제1항·제4항. 일반 정년과 정년 도달 월에 따른 퇴직일. -/
def defaultRetirementAge : Nat := 60
def retirementDate (month : Nat) : Option (Nat × Nat) :=
  if 1 ≤ month ∧ month ≤ 6 then some (6, 30)
  else if 7 ≤ month ∧ month ≤ 12 then some (12, 31)
  else none

/-- 제79조. 징계의 종류. -/
inductive Discipline where
  | dismissal | removal | demotion | suspension | payReduction | reprimand
  deriving Repr, DecidableEq

/-- 제80조제3항·제4항. 정직 및 감봉의 기간과 보수 삭감 비율. -/
abbrev duration (months : Nat) : Prop := 1 ≤ months ∧ months ≤ 3
abbrev suspension (months : Nat) (retainsStatus performsDuties receivesPay : Prop) : Prop :=
  duration months ∧ retainsStatus ∧ ¬ performsDuties ∧ ¬ receivesPay
def reductionRate : Rat := 1 / 3

end KoreanLaw.NationalOfficials
