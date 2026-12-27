import KoreanLaw.Core

/-! 표준시에 관한 법률 -/

namespace KoreanLaw.StandardTime

/-- 본문. 표준자오선과 일광절약시간제 조정 조건. -/
abbrev standardTime (seasonalAdjustment daylightSaving byDecree limitedPeriod : Prop) (degreesEast :
    Nat) : Prop :=
  degreesEast = 135 ∧ (seasonalAdjustment → daylightSaving ∧ byDecree ∧ limitedPeriod)

end KoreanLaw.StandardTime
