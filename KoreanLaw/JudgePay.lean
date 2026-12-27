import KoreanLaw.Core

/-! 법관의 보수에 관한 법률 -/

namespace KoreanLaw.JudgePay

/-- 제3조. 법관의 매월 봉급·기타 보수 지급일과 20일 공휴일 예외. -/
abbrev payday (holidayOnTwentieth : Prop) (day : Nat) : Prop :=
  (¬holidayOnTwentieth → day = 20) ∧ (holidayOnTwentieth → day = 19)

end KoreanLaw.JudgePay
