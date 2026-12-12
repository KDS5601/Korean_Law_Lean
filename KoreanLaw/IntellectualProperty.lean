import KoreanLaw.Core

/-! 지식재산 기본법 -/

namespace KoreanLaw.IntellectualProperty

/-- 제4조제1항. 국가 등의 책무. -/
abbrev policy (state comprehensiveMeasures prepared pursued : Prop) : Prop :=
  state → comprehensiveMeasures ∧ prepared ∧ pursued

/-- 제5조제1항. 다른 법률과의 관계. -/
abbrev legislation (enactRelatedLaw amendRelatedLaw fitsPurpose fitsPrinciples : Prop) : Prop :=
  (enactRelatedLaw ∨ amendRelatedLaw) → fitsPurpose ∧ fitsPrinciples

/-- 제7조제1항. 국가지식재산위원회의 구성 및 운영 중 수치 기준 ‘40명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop := people ≤ 40

/-- 제8조제1항. 국가지식재산 기본계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound8p1 (years : Nat) : Prop := years = 5

/-- 제8조제3항. 국가지식재산 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items8p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16

/-- 제9조제1항. 국가지식재산 시행계획의 수립 중 주기 ‘매년’. -/
def intervalYears9p1 : Nat := 1

/-- 제15조제1항. 연차보고서 중 수치 기준 ‘3개월 이내’. -/
abbrev bound15p1 (months : Nat) : Prop := months ≤ 3

end KoreanLaw.IntellectualProperty
