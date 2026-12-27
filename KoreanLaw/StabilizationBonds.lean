import KoreanLaw.Core

/-! 한국은행 통화안정증권법 -/

namespace KoreanLaw.StabilizationBonds

/-- 제6조. 통화안정증권 만기상환일이 지난 날부터 소멸시효. -/
abbrev prescription (yearsAfterMaturity : Nat) : Prop :=
  yearsAfterMaturity = 3

end KoreanLaw.StabilizationBonds
