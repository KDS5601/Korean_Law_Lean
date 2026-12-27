import KoreanLaw.Core

/-! 등기특별회계법 -/

namespace KoreanLaw.RegistryAccount

/-- 제4조제2항. 일시차입금 상환 재원. -/
abbrev repayment (temporaryLoan repaidFromCurrentYearRevenue : Prop) : Prop :=
  temporaryLoan → repaidFromCurrentYearRevenue

end KoreanLaw.RegistryAccount
