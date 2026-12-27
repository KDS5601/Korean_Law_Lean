import KoreanLaw.Core

/-! 검사의 보수에 관한 법률 -/

namespace KoreanLaw.ProsecutorPay

/-- 제3조제1항. 매월 지급일과 해당일이 공휴일인 경우의 전날 지급. -/
abbrev salaryDay (holidayOnTwentieth : Prop) (day : Nat) : Prop :=
  ((¬holidayOnTwentieth → day = 20) ∧ (holidayOnTwentieth → day = 19))

end KoreanLaw.ProsecutorPay
