import KoreanLaw.Core

/-! 노동절 제정에 관한 법률 -/

namespace KoreanLaw.LaborDay

/-- 본문. 노동절의 날짜와 근로기준법상 유급휴일. -/
abbrev paidHoliday (paidUnderLaborStandards : Prop) (month day : Nat) : Prop :=
  month = 5 ∧ day = 1 ∧ paidUnderLaborStandards

end KoreanLaw.LaborDay
