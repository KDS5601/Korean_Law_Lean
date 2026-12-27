import KoreanLaw.Core

/-! 농어촌구조개선 특별회계법 -/

namespace KoreanLaw.RuralAccount

/-- 제7조제2항. 일시차입금의 원리금 상환. -/
abbrev redemption (temporaryLoan principalPaid interestPaid sameFiscalYear : Prop) : Prop :=
  temporaryLoan → principalPaid ∧ interestPaid ∧ sameFiscalYear

end KoreanLaw.RuralAccount
