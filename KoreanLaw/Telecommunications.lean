import KoreanLaw.Core

/-! 전기통신기본법 -/

namespace KoreanLaw.Telecommunications

/-- 제3조. 전기통신의 관장. -/
abbrev jurisdiction (telecommunicationsMatter specialRuleHere specialRuleElsewhere scienceMinisterInCharge : Prop) : Prop :=
  telecommunicationsMatter ∧ ¬ (specialRuleHere ∨ specialRuleElsewhere) → scienceMinisterInCharge

/-- 제4조. 정부의 시책. -/
abbrev policy (scienceMinister basicMeasures comprehensiveMeasures : Prop) : Prop :=
  scienceMinister → basicMeasures ∧ comprehensiveMeasures

/-- 제47조제2항. 벌칙 중 수치 기준 ‘3년이하’. -/
abbrev bound47p2_1 (years : Nat) : Prop := years ≤ 3

/-- 제47조제2항. 벌칙 중 수치 기준 ‘3천만원이하’. -/
abbrev bound47p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제47조제3항. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound47p3_1 (years : Nat) : Prop := years ≤ 5

/-- 제47조제3항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound47p3_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제47조제4항. 벌칙 중 수치 기준 ‘10년 이하’. -/
abbrev bound47p4_1 (years : Nat) : Prop := years ≤ 10

/-- 제47조제4항. 벌칙 중 수치 기준 ‘1억원 이하’. -/
abbrev bound47p4_2 (hundredMillionWon : Nat) : Prop := hundredMillionWon ≤ 1

/-- 제47조제4항. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound47p4_3 (years : Nat) : Prop := years ≤ 5

/-- 제47조제4항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound47p4_4 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

end KoreanLaw.Telecommunications
