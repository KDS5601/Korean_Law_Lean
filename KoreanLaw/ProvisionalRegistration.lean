import KoreanLaw.Core

/-! 가등기담보 등에 관한 법률 -/

namespace KoreanLaw.ProvisionalRegistration

/-- 제1조. 대물반환 예약 당시 재산 가액이 차용액과 이자의 합계를 초과하는 요건. -/
abbrev valueTest (property principal interest : Nat) : Prop :=
  principal + interest < property

/-- 제3조제1항. 변제기 후 청산금 평가액 또는 청산금이 없다는 통지를 하고 도달일부터 2개월 경과. -/
abbrev notice (afterMaturity assessedNotified noneDueNotified : Prop) (elapsedMonths : Nat) : Prop :=
  afterMaturity ∧ (assessedNotified ∨ noneDueNotified) ∧ 2 ≤ elapsedMonths

/-- 제3조제2항. 복수 부동산이면 소멸시킬 채권 및 비용도 부동산별로 명시. -/
abbrev noticeContents (appraisal claimShown : Prop) (properties : Nat) (claimsAndCostsByProperty : Prop) : Prop :=
  appraisal ∧ claimShown ∧ (2 ≤ properties → claimsAndCostsByProperty)

/-- 제4조제1항. 통지 당시 가액에서 채권과 선순위 피담보채권을 공제한 지급액. -/
def settlement (value claim seniorClaims : Nat) : Nat :=
  value - (claim + seniorClaims)

/-- 제4조제4항. 불리한 특약의 무효와 청산기간 경과 후의 예외. -/
abbrev voidAgreement (contradicts detrimental afterPeriod infringesThirdParty : Prop) : Prop :=
  contradicts ∧ detrimental ∧ ¬(afterPeriod ∧ ¬infringesThirdParty)

end KoreanLaw.ProvisionalRegistration
