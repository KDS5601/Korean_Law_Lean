import KoreanLaw.Core

/-! 민사소송법. 관할·소송능력·기간·판결·상소의 조문별 정의. -/

namespace KoreanLaw.CivilProcedure

/-- 제1조. 법원이 지는 노력 의무와 당사자·소송관계인의 성실 의무. -/
def proceedings (courtStrivesForFairnessSpeedEconomy partiesActFaithfully
    othersActFaithfully : Prop) :=
  courtStrivesForFairnessSpeedEconomy ∧ partiesActFaithfully ∧ othersActFaithfully

/-- 제2조. 피고의 보통재판적 소재지를 관할하는 법원. -/
def generalForum {Place Court : Type} (courtFor : Place → Court) (defendantForum : Place) :=
  courtFor defendantForum

/-- 제3조. 국내 주소, 일정한 거소, 마지막 주소 순으로 정한다.
해당 지점을 알 수 없거나 해당하지 않는 입력은 none이다. -/
def personalForum {Place : Type} (address residence lastAddress : Option Place) : Option Place :=
  address <|> residence <|> lastAddress

/-- 제29조. 합의관할에 관한 요건. -/
abbrev agreedForum (firstInstance agreement specificLegalRelation written : Prop) :=
  firstInstance ∧ agreement ∧ specificLegalRelation ∧ written

/-- 제30조. 관할위반 항변 없이 한 본안 변론 또는 변론준비기일의 진술. -/
abbrev appearanceForum (firstInstance objection arguedMerits statementAtPreparation : Prop) :=
  firstInstance ∧ ¬ objection ∧ (arguedMerits ∨ statementAtPreparation)

/-- 제31조. 전속관할이 있는 경우 적용하지 않는 본조 번호. -/
abbrev excludedByExclusiveForum (exclusive : Prop) (number : Nat) :=
  exclusive ∧ (number = 2 ∨ (7 ≤ number ∧ number ≤ 25) ∨ number = 29 ∨ number = 30)

/-- 제34조제1항. 관할권이 없다고 인정한 부분의 이송 의무. -/
abbrev transferDuty (foundNoJurisdiction mustTransferByDecision : Prop) :=
  foundNoJurisdiction → mustTransferByDecision

/-- 제34조제2항·제4항. 단독판사의 같은 지방법원 합의부 이송 요건. -/
abbrev discretionaryTransfer (hasJurisdiction appropriate exclusive : Prop) :=
  hasJurisdiction ∧ appropriate ∧ ¬ exclusive

/-- 제51조. 이 법에 특별한 규정이 없는 경우의 보충 적용. -/
abbrev capacityFallback (specialProvision followCivilAndOtherLaw : Prop) :=
  ¬ specialProvision → followCivilAndOtherLaw

/-- 제55조제1항. 미성년자와 피성년후견인의 법정대리 및 각 예외. -/
abbrev needsRepresentative (minor independentAct adultWard protectedByCourtOrder : Prop) :=
  (minor ∧ ¬ independentAct) ∨ (adultWard ∧ ¬ protectedByCourtOrder)

/-- 제55조제2항. 피한정후견인의 행위 중 동의가 필요한 경우. -/
abbrev limitedWardRepresentation (needsConsent representedByAuthorizedGuardian : Prop) :=
  needsConsent → representedByAuthorizedGuardian

/-- 제170조. 기간 계산은 민법에 따른다. 구체적 계산 규칙을 외부에서 받는다. -/
def periodRule (civilRule : DayRule) : DayRule := civilRule

/-- 제171조. 시작 시점을 따로 정하지 않은 재판상 기간의 기산점. -/
def periodStart (specified : Option Nat) (effectiveAt : Nat) := specified.getD effectiveAt

/-- 제172조제1항·제2항. 불변기간 자체의 신축과 원격지에 대한 부가기간을 구별한다. -/
abbrev mayAdjust (fixedPeriod : Prop) := ¬ fixedPeriod
abbrev mayAddTravelTime (fixedPeriod remoteAddressOrResidence : Prop) :=
  fixedPeriod ∧ remoteAddressOrResidence

/-- 제173조제1항. 책임질 수 없는 사유가 없어진 때 외국에 있었는지에 따른 추후보완 기간(일). -/
def restorationDays (abroadWhenCauseEnded : Bool) := if abroadWhenCauseEnded then 30 else 14

/-- 제173조제1항. 기한은 사유 소멸일부터 법정 방식에 따라 계산한 말일이다. -/
abbrev restorationTest (missedFixedPeriod beyondControl : Prop) (filed deadline : Nat) :=
  missedFixedPeriod ∧ beyondControl ∧ filed ≤ deadline

/-- 제203조. 판결의 대상은 신청 범위 안에 있어야 한다. -/
def disposition {Matter : Type} (requested adjudicated : Matter → Prop) :=
  ∀ m, adjudicated m → requested m

/-- 제216조제1항. 확정판결 주문에 포함된 사항의 기판력. -/
abbrev resJudicata (finalJudgment inOperativePart : Prop) := finalJudgment ∧ inOperativePart

/-- 제216조제2항. 상계로 대항한 액수의 한도. -/
abbrev setoffLimit (opposedAmount coveredAmount : Nat) := coveredAmount ≤ opposedAmount

/-- 제218조제1항. 승계의 기준은 변론 종결 시, 무변론 판결이면 판결 선고 시이다. -/
abbrev boundByJudgment (party successorAfterCutoff holderOnTheirBehalf : Prop) :=
  party ∨ successorAfterCutoff ∨ holderOnTheirBehalf

/-- 제396조. 항소기간은 송달일부터 2주인 불변기간이고 송달 전에도 항소할 수 있다. -/
def appealWeeks : Nat := 2
abbrev appealTiming (beforeService : Prop) (filed twoWeekDeadline : Nat) :=
  beforeService ∨ filed ≤ twoWeekDeadline

/-- 제397조. 항소장 제출 법원과 기재사항. -/
abbrev appealForm (filedWithFirstCourt partiesAndRepresentatives judgmentIdentified reliefStated : Prop) :=
  filedWithFirstCourt ∧ partiesAndRepresentatives ∧ judgmentIdentified ∧ reliefStated

/-- 제425조. 상고와 상고심 절차에 대한 준용. -/
abbrev finalAppealFallback (specialProvision applyAppealChapter : Prop) :=
  ¬ specialProvision → applyAppealChapter

end KoreanLaw.CivilProcedure
