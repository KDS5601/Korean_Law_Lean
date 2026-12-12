import KoreanLaw.Core

/-! 해양수산발전 기본법 -/

namespace KoreanLaw.OceanPolicy

/-- 제4조. 다른 법률과의 관계. -/
abbrev legislation (enactOceanLaw amendOceanLaw fitsPurpose fitsPrinciples : Prop) : Prop :=
  (enactOceanLaw ∨ amendOceanLaw) → fitsPurpose ∧ fitsPrinciples

/-- 제5조제1항. 국가 등의 기본책무. -/
abbrev conservation (state localGov marineEnvironment marineResources ecosystems : Prop) : Prop :=
  (state ∨ localGov) → marineEnvironment ∧ marineResources ∧ ecosystems

/-- 제6조제1항. 해양수산발전기본계획 중 수치 기준 ‘10년마다’. -/
abbrev bound6p1 (years : Nat) : Prop := years = 10

/-- 제6조제2항. 해양수산발전기본계획 중 각 호의 결합(모두). -/
abbrev items6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제4항. 해양수산발전기본계획 중 주기 ‘매년’. -/
def intervalYears6p4 : Nat := 1

/-- 제6조제6항. 해양수산발전기본계획 중 주기 ‘매년’. -/
def intervalYears6p6 : Nat := 1

/-- 제8조제1항. 위원회의 구성 등 중 수치 기준 ‘25인 이내’. -/
abbrev bound8p1 (people : Nat) : Prop := people ≤ 25

/-- 제8조제4항. 위원회의 구성 등 중 수치 기준 ‘5인 이상’. -/
abbrev bound8p4 (people : Nat) : Prop := 5 ≤ people

end KoreanLaw.OceanPolicy
