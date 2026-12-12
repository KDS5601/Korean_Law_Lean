import KoreanLaw.Core

/-! 철도산업발전기본법 -/

namespace KoreanLaw.Railways

/-- 제2조. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev items2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제1항. 시책의 기본방향. -/
abbrev policy (state pursuingRailwayPolicy efficiencyConsidered publicFunctionConsidered : Prop) : Prop :=
  state ∧ pursuingRailwayPolicy → efficiencyConsidered ∧ publicFunctionConsidered

/-- 제5조제1항. 철도산업발전기본계획의 수립 등. -/
abbrev plan (transportMinister planAdopted planImplemented : Prop) : Prop :=
  transportMinister → planAdopted ∧ planImplemented

/-- 제5조제1항. 철도산업발전기본계획의 수립 등 중 수치 기준 ‘5년 단위’. -/
abbrev bound5p1 (years : Nat) : Prop := years = 5

/-- 제6조제3항. 철도산업위원회 중 수치 기준 ‘25인 이내’. -/
abbrev bound6p3 (people : Nat) : Prop := people ≤ 25

/-- 제9조제3항. 철도산업전문인력의 교육ㆍ훈련 등 중 주기 ‘매년’. -/
def intervalYears9p3 : Nat := 1

/-- 제34조제1항. 특정노선 폐지 등의 승인 중 각 호의 결합(어느 하나). -/
abbrev items34p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제1항. 승인의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev items35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound40p1_1 (years : Nat) : Prop := years ≤ 3

/-- 제40조제1항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound40p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제40조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items40p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제2항. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound40p2_1 (years : Nat) : Prop := years ≤ 2

/-- 제40조제2항. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound40p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제42조제1항. 과태료 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound42p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

end KoreanLaw.Railways
