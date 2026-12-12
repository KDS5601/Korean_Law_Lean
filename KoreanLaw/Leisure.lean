import KoreanLaw.Core

/-! 국민여가활성화기본법 -/

namespace KoreanLaw.Leisure

/-- 제4조. 국가 및 지방자치단체의 책무. -/
abbrev leisurePolicy (state localGov improvesQualityOfLifePotential adopted implemented : Prop) : Prop :=
  (state ∨ localGov) → improvesQualityOfLifePotential ∧ adopted ∧ implemented

/-- 제7조제1항. 여가 활성화 기본계획 및 시행계획 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 여가 활성화 기본계획 및 시행계획 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제7조제3항. 여가 활성화 기본계획 및 시행계획 중 주기 ‘매년’. -/
def intervalYears7p3 : Nat := 1

/-- 제14조. 사회적 약자의 여가활동 지원 중 수치 기준 ‘18세 미만’. -/
abbrev bound14 (age : Nat) : Prop := age < 18

end KoreanLaw.Leisure
