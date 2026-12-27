import KoreanLaw.Core

/-! 재외공관용 재산의 취득ㆍ관리 등에 관한 특례법 -/

namespace KoreanLaw.MissionProperty

/-- 제3조제2항. 재외공관용 자동차 교체 후 잔액과 부족액의 처리. -/
abbrev adjustment (replacementPurchased surplus treasuryRevenue shortfall coveredWithinBudget :
    Prop) : Prop :=
  replacementPurchased → ((surplus → treasuryRevenue) ∧ (shortfall → coveredWithinBudget))

end KoreanLaw.MissionProperty
