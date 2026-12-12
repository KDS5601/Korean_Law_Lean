import KoreanLaw.Core

/-! 방송통신발전 기본법 -/

namespace KoreanLaw.Communications

/-- 제4조제1항. 시청자와 이용자의 권익 보호. -/
abbrev equalTreatment (serviceProvider providingServices justCause viewerDiscrimination userDiscrimination : Prop) : Prop :=
  serviceProvider ∧ providingServices ∧ ¬ justCause → ¬ (viewerDiscrimination ∨ userDiscrimination)

/-- 제5조제2항. 방송통신 규제의 원칙 중 주기 ‘매년’. -/
def intervalYears5p2 : Nat := 1

/-- 제6조. 다른 법률과의 관계. -/
abbrev applicability (communicationsMatter specialRule thisActApplies : Prop) : Prop :=
  communicationsMatter ∧ ¬ specialRule → thisActApplies

/-- 제8조제2항. 방송통신기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items8p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제25조의2제1항. 분담금에 대한 이의신청 중 수치 기준 ‘60일 이내’. -/
abbrev bound25s2p1 (days : Nat) : Prop := days ≤ 60

/-- 제25조의2제2항. 분담금에 대한 이의신청 중 수치 기준 ‘30일 이내’. -/
abbrev bound25s2p2 (days : Nat) : Prop := days ≤ 30

/-- 제26조제1항. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev items26p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 item9s2 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제27조제3항. 기금의 관리ㆍ운용 중 수치 기준 ‘10명 이내’. -/
abbrev bound27p3 (people : Nat) : Prop := people ≤ 10

/-- 제28조제5항. 기술기준 중 각 호의 결합(어느 하나). -/
abbrev items28p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제2항. 방송통신재난관리기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items35p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제37조의2제2항. 재난 시 무선통신시설의 공동이용 등 중 각 호의 결합(모두). -/
abbrev items37s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제40조제1항. 재난방송 등 중 각 호의 결합(어느 하나). -/
abbrev items40p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제2항. 재난방송 등 중 각 호의 결합(어느 하나). -/
abbrev items40p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 보고ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev items43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev items45 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound46_1 (years : Nat) : Prop := years ≤ 1

/-- 제46조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound46_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제48조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items48p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제48조제1항. 과태료 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound48p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제48조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items48p2 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9

/-- 제48조제2항. 과태료 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound48p2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

end KoreanLaw.Communications
