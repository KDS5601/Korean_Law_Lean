import KoreanLaw.Core

/-! 국경일에 관한 법률 -/

namespace KoreanLaw.NationalDays

/-- 제2조. 3·1절, 제헌절, 광복절, 개천절, 한글날의 월·일. -/
abbrev nationalDay (month day : Nat) : Prop :=
  (month, day) = (3, 1) ∨ (month, day) = (7, 17) ∨ (month, day) = (8, 15) ∨ (month, day) =
    (10, 3) ∨ (month, day) = (10, 9)

end KoreanLaw.NationalDays
