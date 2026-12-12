import KoreanLaw.Core

/-! 소방공무원 보건안전 및 복지 기본법 -/

namespace KoreanLaw.FirefighterWelfare

/-- 제3조제1항. 국가 등의 책무. -/
abbrev conditions (state localGov healthSafetyAndWelfareConditions : Prop) : Prop :=
  (state ∨ localGov) → healthSafetyAndWelfareConditions

/-- 제4조제1항. 소방관서의 장의 의무. -/
abbrev prevention (fireAgencyHead compliesWithSafetyStandards : Prop) : Prop :=
  fireAgencyHead → compliesWithSafetyStandards

/-- 제7조제1항. 소방공무원 보건안전 및 복지 기본계획 등의 수립ㆍ시행 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 소방공무원 보건안전 및 복지 기본계획 등의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제3항. 소방공무원 보건안전 및 복지 기본계획 등의 수립ㆍ시행 중 주기 ‘매년’. -/
def intervalYears7p3 : Nat := 1

/-- 제7조제5항. 소방공무원 보건안전 및 복지 기본계획 등의 수립ㆍ시행 중 수치 기준 ‘5년마다’. -/
abbrev bound7p5 (years : Nat) : Prop := years = 5

/-- 제8조제1항. 소방공무원 보건안전 및 복지 집행계획의 수립ㆍ시행 중 주기 ‘매년’. -/
def intervalYears8p1 : Nat := 1

/-- 제9조제2항. 소방공무원 보건안전 및 복지 정책심의위원회 중 수치 기준 ‘15명 이내’. -/
abbrev bound9p2 (people : Nat) : Prop := people ≤ 15

/-- 제18조제2항. 질병소견자에 대한 소방업무 수행의 제한 중 수치 기준 ‘7일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop := days ≤ 7

end KoreanLaw.FirefighterWelfare
