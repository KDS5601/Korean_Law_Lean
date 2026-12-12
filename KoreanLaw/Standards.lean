import KoreanLaw.Core

/-! 국가표준기본법 -/

namespace KoreanLaw.Standards

/-- 제2조. 적용범위. -/
abbrev scope (socioeconomicActivity nationalStandardsRequired thisActApplies : Prop) : Prop :=
  socioeconomicActivity ∧ nationalStandardsRequired → thisActApplies

/-- 제4조의2. 다른 법률과의 관계. -/
abbrev applicability (nationalStandardsMatter specialRule thisActApplies : Prop) : Prop :=
  nationalStandardsMatter ∧ ¬ specialRule → thisActApplies

/-- 제5조제3항. 국가표준심의회 중 수치 기준 ‘25명 이내’. -/
abbrev bound5p3 (people : Nat) : Prop := people ≤ 25

/-- 제7조제1항. 국가표준기본계획의 수립 중 수치 기준 ‘5년 단위’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제3항. 국가표준기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items7p3 (item1 item2 item3 item4 item5 item6 item7 item7s2 item7s3 item7s4 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item7s2 ∧ item7s3 ∧ item7s4 ∧ item8

/-- 제8조제1항. 국가표준시행계획의 수립 중 주기 ‘매년’. -/
def intervalYears8p1 : Nat := 1

/-- 제23조제5항. 시험ㆍ검사기관 인정 등 중 수치 기준 ‘4년 이상’. -/
abbrev bound23p5 (years : Nat) : Prop := 4 ≤ years

/-- 제27조제2항. 국가표준 관련 사업에 대한 출연 중 각 호의 결합(어느 하나). -/
abbrev items27p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.Standards
