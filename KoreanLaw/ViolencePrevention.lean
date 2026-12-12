import KoreanLaw.Core

/-! 여성폭력방지기본법 -/

namespace KoreanLaw.ViolencePrevention

/-- 제4조제1항. 국가와 지방자치단체의 책무. -/
abbrev prevention (state localGov comprehensiveMeasures adopted implemented : Prop) : Prop :=
  (state ∨ localGov) → comprehensiveMeasures ∧ adopted ∧ implemented

/-- 제5조제1항. 권리와 의무. -/
abbrev freedom (person rightToSafety rightToFreedomFromViolence : Prop) : Prop :=
  person → rightToSafety ∧ rightToFreedomFromViolence

/-- 제7조제1항. 여성폭력방지정책 기본계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 여성폭력방지정책 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제1항. 연도별 시행계획의 수립 등 중 주기 ‘매년’. -/
def intervalYears8p1 : Nat := 1

/-- 제8조제2항. 연도별 시행계획의 수립 등 중 주기 ‘매년’. -/
def intervalYears8p2 : Nat := 1

/-- 제10조제3항. 여성폭력방지위원회 중 수치 기준 ‘30명 이내’. -/
abbrev bound10p3 (people : Nat) : Prop := people ≤ 30

/-- 제12조제2항. 실태조사 중 수치 기준 ‘3년마다’. -/
abbrev bound12p2 (years : Nat) : Prop := years = 3

end KoreanLaw.ViolencePrevention
