import KoreanLaw.Core

/-! 재한외국인 처우 기본법 -/

namespace KoreanLaw.ForeignResidents

/-- 제3조. 국가 및 지방자치단체의 책무. -/
abbrev policy (state localGov adoptionEffort implementationEffort : Prop) : Prop :=
  (state ∨ localGov) → adoptionEffort ∧ implementationEffort

/-- 제4조. 다른 법률과의 관계. -/
abbrev legislation (state enactRelatedLaw amendRelatedLaw fitsPurpose : Prop) : Prop :=
  state ∧ (enactRelatedLaw ∨ amendRelatedLaw) → fitsPurpose

/-- 제5조제1항. 외국인정책의 기본계획 중 수치 기준 ‘5년마다’. -/
abbrev bound5p1 (years : Nat) : Prop := years = 5

/-- 제5조제2항. 외국인정책의 기본계획 중 각 호의 결합(모두). -/
abbrev items5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제8조제3항. 외국인정책위원회 중 수치 기준 ‘30인 이내’. -/
abbrev bound8p3 (people : Nat) : Prop := people ≤ 30

end KoreanLaw.ForeignResidents
