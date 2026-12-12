import KoreanLaw.Core

/-! 재외동포기본법 -/

namespace KoreanLaw.OverseasKoreans

/-- 제3조제1항. 재외동포정책의 기본방향. -/
abbrev development (state effortForStableCommunityDevelopment : Prop) : Prop :=
  state → effortForStableCommunityDevelopment

/-- 제4조제1항. 국가의 책무. -/
abbrev policy (state rightsAndTiesPolicyAdopted implemented : Prop) : Prop :=
  state → rightsAndTiesPolicyAdopted ∧ implemented

/-- 제7조제1항. 기본계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제8조제3항. 시행계획 등의 수립 및 평가 중 주기 ‘매년’. -/
def intervalYears8p3 : Nat := 1

/-- 제10조제3항. 재외동포정책위원회 중 수치 기준 ‘25명 이내’. -/
abbrev bound10p3 (people : Nat) : Prop := people ≤ 25

/-- 제16조. 국회 보고 중 주기 ‘매년’. -/
def intervalYears16 : Nat := 1

end KoreanLaw.OverseasKoreans
