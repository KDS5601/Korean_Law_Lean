import KoreanLaw.Core

/-! 수산업ㆍ어촌 발전 기본법 -/

namespace KoreanLaw.Fisheries

/-- 제5조제1항. 수산인의 날. -/
abbrev annualDay (month day : Nat) : Prop :=
  month = 4 ∧ day = 1

/-- 제6조. 다른 법률과의 관계. -/
abbrev legislation (enactFisheriesLaw amendFisheriesLaw conforms : Prop) : Prop :=
  (enactFisheriesLaw ∨ amendFisheriesLaw) → conforms

/-- 제7조제1항. 수산업ㆍ어촌 발전 기본계획 등의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 수산업ㆍ어촌 발전 기본계획 등의 수립 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제10조제1항. 수산업ㆍ어촌에 관한 연차보고서 중 주기 ‘매년’. -/
def intervalYears10p1 : Nat := 1

/-- 제10조제2항. 수산업ㆍ어촌에 관한 연차보고서 중 주기 ‘매년’. -/
def intervalYears10p2 : Nat := 1

/-- 제35조의2제1항. 기후변화에 따른 수산업ㆍ어촌 영향 등 평가 중 수치 기준 ‘5년마다’. -/
abbrev bound35s2p1 (years : Nat) : Prop := years = 5

/-- 제52조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev items52 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.Fisheries
