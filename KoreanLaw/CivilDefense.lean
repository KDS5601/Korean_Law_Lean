import KoreanLaw.Core

/-! 민방위기본법 -/

namespace KoreanLaw.CivilDefense

/-- 제4조제1항. 재정상의 조치. -/
abbrev funding (state localGov necessaryFinancialMeasures : Prop) : Prop :=
  (state ∨ localGov) → necessaryFinancialMeasures

/-- 제5조. 다른 법률과의 관계. -/
abbrev priority (civilDefenseMatter militaryNecessityLaw otherLawFirst thisActFirst : Prop) : Prop :=
  civilDefenseMatter → ((militaryNecessityLaw → otherLawFirst) ∧ (¬ militaryNecessityLaw → thisActFirst))

/-- 제19조제6항. 편성 중 수치 기준 ‘65세 이상’. -/
abbrev bound19p6 (age : Nat) : Prop := 65 ≤ age

/-- 제23조제3항. 민방위 대원의 교육훈련 중 각 호의 결합(어느 하나). -/
abbrev items23p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제3항. 동원 중 각 호의 결합(어느 하나). -/
abbrev items26p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items35 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound35_1 (years : Nat) : Prop := years ≤ 2

/-- 제35조. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound35_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제36조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items36 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound36_1 (years : Nat) : Prop := years ≤ 1

/-- 제36조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound36_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제37조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items37 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조. 벌칙 중 수치 기준 ‘6개월 이하’. -/
abbrev bound37_1 (months : Nat) : Prop := months ≤ 6

/-- 제37조. 벌칙 중 수치 기준 ‘500만원 이하’. -/
abbrev bound37_2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제38조. 벌칙 중 수치 기준 ‘30만원 이하’. -/
abbrev bound38 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 30

/-- 제39조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items39p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제1항. 과태료 중 수치 기준 ‘30만원 이하’. -/
abbrev bound39p1 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 30

end KoreanLaw.CivilDefense
