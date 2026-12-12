import KoreanLaw.Core

/-! 전기산업발전기본법 -/

namespace KoreanLaw.ElectricityIndustry

/-- 제4조. 국가의 책무. -/
abbrev development (state sustainablePolicy administrativeSupportEffort financialSupportEffort : Prop) : Prop :=
  state → sustainablePolicy ∧ administrativeSupportEffort ∧ financialSupportEffort

/-- 제5조제1항. 전기의 날 제정 및 운영. -/
abbrev annualDay (month day : Nat) : Prop :=
  month = 4 ∧ day = 10

/-- 제7조제1항. 전기산업발전기본계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 전기산업발전기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

end KoreanLaw.ElectricityIndustry
