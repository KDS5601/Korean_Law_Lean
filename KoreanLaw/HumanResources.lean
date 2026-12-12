import KoreanLaw.Core

/-! 인적자원개발 기본법 -/

namespace KoreanLaw.HumanResources

/-- 제3조. 다른 법률과의 관계. -/
abbrev priority (humanResourceDevelopment thisActFirst : Prop) : Prop :=
  humanResourceDevelopment → thisActFirst

/-- 제4조제1항. 국가 등의 책무. -/
abbrev support (state comprehensivePolicy administrativeSupportPlan financialSupportPlan : Prop) : Prop :=
  state → comprehensivePolicy ∧ administrativeSupportPlan ∧ financialSupportPlan

/-- 제5조제2항. 인적자원개발기본계획 등의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound5p2 (years : Nat) : Prop := years = 5

/-- 제5조제5항. 인적자원개발기본계획 등의 수립 중 각 호의 결합(모두). -/
abbrev items5p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제7항. 인적자원개발기본계획 등의 수립 중 주기 ‘매년’. -/
def intervalYears5p7 : Nat := 1

/-- 제5조의2. 국회에 대한 보고 중 주기 ‘매년’. -/
def intervalYears5s2 : Nat := 1

/-- 제7조제4항. 국가인적자원위원회 중 수치 기준 ‘30인 이내’. -/
abbrev bound7p4 (people : Nat) : Prop := people ≤ 30

/-- 제9조제5항. 위원회의 특정평가 등 중 주기 ‘매년’. -/
def intervalYears9p5 : Nat := 1

/-- 제14조제3항. 인적자원개발 우수기관 등에 대한 인증 중 각 호의 결합(어느 하나). -/
abbrev items14p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.HumanResources
