import KoreanLaw.Core

/-! 우체국보험특별회계법 -/

namespace KoreanLaw.PostalInsuranceAccount

/-- 제5조제2항. 적립금 운용의 네 가지 요건. -/
abbrev management (safety liquidity profitability publicInterest : Prop) : Prop :=
  safety ∧ liquidity ∧ profitability ∧ publicInterest

end KoreanLaw.PostalInsuranceAccount
