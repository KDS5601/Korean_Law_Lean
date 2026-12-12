import KoreanLaw.Core

/-! 지속가능한 기반시설 관리 기본법 -/

namespace KoreanLaw.Infrastructure

/-- 제4조제1항. 적용대상 중 각 호의 결합(모두). -/
abbrev items4p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제5조제1항. 국가 등의 책무. -/
abbrev policy (state localGov comprehensiveMeasures adopted implemented : Prop) : Prop :=
  (state ∨ localGov) → comprehensiveMeasures ∧ adopted ∧ implemented

/-- 제7조제1항. 다른 법률과의 관계. -/
abbrev legislation (enactRelatedLaw amendRelatedLaw fitsPurpose fitsBasicPrinciples : Prop) : Prop :=
  (enactRelatedLaw ∨ amendRelatedLaw) → fitsPurpose ∧ fitsBasicPrinciples

/-- 제8조제1항. 기반시설 관리 기본계획 중 수치 기준 ‘5년 단위’. -/
abbrev bound8p1 (years : Nat) : Prop := years = 5

/-- 제8조제2항. 기반시설 관리 기본계획 중 각 호의 결합(모두). -/
abbrev items8p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제9조제1항. 기반시설 관리계획 중 수치 기준 ‘5년 단위’. -/
abbrev bound9p1 (years : Nat) : Prop := years = 5

/-- 제9조의2제1항. 기반시설 관리실행계획의 수립ㆍ시행 중 주기 ‘매년’. -/
def intervalYears9s2p1 : Nat := 1

/-- 제18조제3항. 기반시설관리위원회 중 수치 기준 ‘10명 이상’. -/
abbrev bound18p3_1 (people : Nat) : Prop := 10 ≤ people

/-- 제18조제3항. 기반시설관리위원회 중 수치 기준 ‘30명 이내’. -/
abbrev bound18p3_2 (people : Nat) : Prop := people ≤ 30

/-- 제29조. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound29_1 (years : Nat) : Prop := years ≤ 2

/-- 제29조. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound29_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

end KoreanLaw.Infrastructure
