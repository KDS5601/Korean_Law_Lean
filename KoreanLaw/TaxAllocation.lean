import KoreanLaw.Core

/-! 국세와 지방세의 조정 등에 관한 법률 -/

namespace KoreanLaw.TaxAllocation

/-- 제4조. 국가·지자체의 과세물건 중복 세법 제정 금지. -/
abbrev overlap (statutoryException sameTaxObject enacted : Prop) : Prop :=
  sameTaxObject ∧ ¬statutoryException → ¬enacted

end KoreanLaw.TaxAllocation
