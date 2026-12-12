import KoreanLaw.Core

/-! 공공기관의 정보공개에 관한 법률 -/

namespace KoreanLaw.InformationDisclosure

/-- 제2조제1호. 정보의 요건. -/
abbrev information (createdOnDuty acquiredOnDuty managed recorded : Prop) : Prop :=
  (createdOnDuty ∨ acquiredOnDuty) ∧ managed ∧ recorded

/-- 제3조. 공공기관이 보유·관리하는 정보의 공개 원칙. -/
abbrev disclosurePrinciple (heldOrManaged proactiveDisclosureUnderAct : Prop) : Prop :=
  heldOrManaged → proactiveDisclosureUnderAct

/-- 제5조제1항. 국민의 정보공개 청구권. -/
abbrev citizenRight (citizen hasRightToRequest : Prop) : Prop :=
  citizen → hasRightToRequest

/-- 제8조제1항·제2항. 정보목록의 비치·공개 및 시설 확보. -/
abbrev inventoryEntry (exemptPart available published : Prop) : Prop :=
  ¬ exemptPart → available ∧ published
abbrev facilities (locationSecured equipmentAvailable : Prop) : Prop :=
  locationSecured ∧ equipmentAvailable

/-- 제10조제1항. 정보공개 청구 방식. -/
inductive RequestMethod where
  | application | oral
  deriving Repr, DecidableEq

/-- 제11조제1항·제2항. 공개 결정 기간 및 연장 요건. -/
def decisionDays : Nat := 10
abbrev extension (unavoidableDelay writtenNoticeWithReasons : Prop) (extraDays : Nat) : Prop :=
  unavoidableDelay ∧ writtenNoticeWithReasons ∧ 0 < extraDays ∧ extraDays ≤ 10

/-- 제12조제2항. 정보공개심의회 구성. -/
abbrev panelSize (membersIncludingChair chairs : Nat) : Prop :=
  5 ≤ membersIncludingChair ∧ membersIncludingChair ≤ 7 ∧ chairs = 1

/-- 제13조제1항·제2항. 공개 결정 시 통지 및 사본·복제물 교부. -/
abbrev disclosureNotice (timeAndPlaceNotified copiesRequested copiesDelivered : Prop) : Prop :=
  timeAndPlaceNotified ∧ (copiesRequested → copiesDelivered)

/-- 제14조. 비공개 부분을 제외한 부분 공개 요건. -/
abbrev partialDisclosure (mixed separable consistentWithRequest : Prop) : Prop :=
  mixed ∧ separable ∧ consistentWithRequest

/-- 제15조제1항·제2항. 전자적 공개 요청과 변환. -/
abbrev electronicRequired (heldElectronically requested exceptionallyDifficult : Prop) : Prop :=
  heldElectronically ∧ requested ∧ ¬ exceptionallyDifficult
abbrev conversionPermitted (heldElectronically requested substantialDisruption
    riskOfImpairment : Prop) : Prop :=
  ¬ heldElectronically ∧ requested ∧ ¬ substantialDisruption ∧ ¬ riskOfImpairment

/-- 제16조. 즉시 또는 말로 처리가 가능한 정보의 공개. -/
abbrev immediateDisclosure (immediateOrOral preparedForDisclosure publicRelations
    decidedAndQuick designatedByHead : Prop) : Prop :=
  immediateOrOral ∧ (preparedForDisclosure ∨ publicRelations ∨ decidedAndQuick ∨ designatedByHead)

/-- 제17조제1항·제2항. 실비 한도와 감면 사유. -/
abbrev costLimit (charged actualCost : Nat) : Prop := charged ≤ actualCost
abbrev mayReduceCost (recognizedPublicWelfareNeed : Prop) : Prop := recognizedPublicWelfareNeed

/-- 제18조제1항. 청구인의 이의신청. -/
abbrev objection (contestsDenial contestsPartial noDecisionAfterTwentyDays written : Prop)
    (daysSinceTrigger : Nat) : Prop :=
  (contestsDenial ∨ contestsPartial ∨ noDecisionAfterTwentyDays) ∧ written ∧ daysSinceTrigger ≤ 30

/-- 제18조제2항·제3항. 심의회 생략 사유 및 이의신청 결정기간. -/
abbrev mayOmitPanel (alreadyConsidered simpleOrRepetitive statutorySecret : Prop) : Prop :=
  alreadyConsidered ∨ simpleOrRepetitive ∨ statutorySecret
def objectionDays : Nat := 7
abbrev extendObjection (unavoidableDelay reasonsNotified : Prop) (extraDays : Nat) : Prop :=
  unavoidableDelay ∧ reasonsNotified ∧ 0 < extraDays ∧ extraDays ≤ 7

/-- 제19조제1항·제2항. 이의신청을 거치지 않고도 청구할 수 있는 행정심판. -/
abbrev administrativeAppeal (contestsDecision noDecisionAfterTwentyDays : Prop) : Prop :=
  contestsDecision ∨ noDecisionAfterTwentyDays

/-- 제20조제1항. 행정소송 제기 사유. -/
abbrev administrativeSuit (contestsDecision noDecisionAfterTwentyDays : Prop) : Prop :=
  contestsDecision ∨ noDecisionAfterTwentyDays

/-- 제21조. 제3자의 비공개 요청·이의신청 및 공개 실시까지의 기간. -/
abbrev thirdPartyRequest (daysSinceNotice : Nat) : Prop := daysSinceNotice ≤ 3
abbrev thirdPartyObjection (daysSinceDecisionNotice : Nat) : Prop := daysSinceDecisionNotice ≤ 7
abbrev disclosureInterval (daysAfterDecision : Nat) : Prop := 30 ≤ daysAfterDecision

/-- 제23조제1항·제2항. 정보공개위원회 구성. -/
abbrev commission (members chairs viceChairs nonOfficials : Nat)
    (chairIsNonOfficial genderConsidered : Prop) : Prop :=
  members = 11 ∧ chairs = 1 ∧ viceChairs = 1 ∧ nonOfficials = 7 ∧
    chairIsNonOfficial ∧ genderConsidered

/-- 제26조제1항. 국회에 제출하는 전년도 보고서. -/
abbrev annualReport (coversPreviousYear beforeRegularSession submittedToAssembly : Prop) : Prop :=
  coversPreviousYear ∧ beforeRegularSession ∧ submittedToAssembly

/-- 제28조. 정당한 정보공개를 이유로 한 불이익 금지. -/
abbrev prohibitedDisadvantage (dueToLawfulDisclosure personnelDisadvantage
    workingConditionsDiscrimination : Prop) : Prop :=
  dueToLawfulDisclosure ∧ (personnelDisadvantage ∨ workingConditionsDiscrimination)

/-- 제29조제2항. 열거된 기간의 일수 계산에 첫날부터 각 날짜를 입력. -/
structure CalendarDay where
  publicHoliday : Bool
  saturday : Bool
  deriving Repr
def countedDays (fromFirstDay : List CalendarDay) : Nat :=
  (fromFirstDay.filter fun d => !d.publicHoliday && !d.saturday).length

end KoreanLaw.InformationDisclosure
