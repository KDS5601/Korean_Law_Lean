import KoreanLaw.Core

/-! 경찰공무원 보건안전 및 복지 기본법 -/

namespace KoreanLaw.PoliceWelfare

/-- 제4조. 다른 법률과의 관계. -/
abbrev applicability (policeHealthOrWelfare specialRule thisActApplies : Prop) : Prop :=
  policeHealthOrWelfare ∧ ¬ specialRule → thisActApplies

/-- 제5조제1항. 경찰공무원 보건안전 및 복지증진 기본계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound5p1 (years : Nat) : Prop := years = 5

/-- 제5조제3항. 경찰공무원 보건안전 및 복지증진 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items5p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제4항. 경찰공무원 보건안전 및 복지증진 기본계획의 수립 등 중 주기 ‘매년’. -/
def intervalYears5p4 : Nat := 1

/-- 제6조제1항. 현황조사. -/
abbrev survey (policeChief coastGuardChief surveyConducted resultsInPlan : Prop) : Prop :=
  (policeChief ∨ coastGuardChief) → surveyConducted ∧ resultsInPlan

/-- 제6조제1항. 현황조사 중 수치 기준 ‘5년마다’. -/
abbrev bound6p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 경찰공무원 보건안전 및 복지증진 정책심의위원회 중 수치 기준 ‘22명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop := people ≤ 22

end KoreanLaw.PoliceWelfare
