import KoreanLaw.Core

/-! 관광기본법 -/

namespace KoreanLaw.Tourism

/-- 제2조. 정부의 시책. -/
abbrev tourismPolicy (government basicMeasures comprehensiveMeasures : Prop) : Prop :=
  government → basicMeasures ∧ comprehensiveMeasures

/-- 제2조의2. 다른 법률과의 관계. -/
abbrev legislation (enactTourismLaw amendTourismLaw fitsPurpose : Prop) : Prop :=
  (enactTourismLaw ∨ amendTourismLaw) → fitsPurpose

/-- 제3조제1항. 관광진흥계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound3p1 (years : Nat) : Prop := years = 5

/-- 제3조제2항. 관광진흥계획의 수립 중 각 호의 결합(모두). -/
abbrev items3p2 (item1 item1s2 item2 item3 item3s2 item4 item5 item6 item6s2 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item1s2 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item7 ∧ item8 ∧ item9

/-- 제3조제4항. 관광진흥계획의 수립 중 주기 ‘매년’. -/
def intervalYears3p4 : Nat := 1

/-- 제4조. 연차보고 중 주기 ‘매년’. -/
def intervalYears4 : Nat := 1

end KoreanLaw.Tourism
