import KoreanLaw.Core

/-! 군인의 지위 및 복무에 관한 기본법 -/

namespace KoreanLaw.MilitaryService

/-- 제4조제1항. 국가의 책무. -/
abbrev basicRights (state safeguardsEstablished policiesActivelyPursued : Prop) : Prop :=
  state → safeguardsEstablished ∧ policiesActivelyPursued

/-- 제7조제1항. 군인복무기본정책 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 군인복무기본정책 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조제1항. 위원회의 구성 등 중 수치 기준 ‘12명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop := people ≤ 12

/-- 제9조제4항. 위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev items9p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 영내대기의 금지 중 각 호의 결합(어느 하나). -/
abbrev items12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제2항. 휴가 등의 보장 중 각 호의 결합(어느 하나). -/
abbrev items18p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제37조제2항. 다문화 존중 중 수치 기준 ‘1회 이상’. -/
abbrev bound37p2 (times : Nat) : Prop := 1 ≤ times

/-- 제38조제1항. 기본권교육 및 성인지교육등 중 수치 기준 ‘4회 이상’. -/
abbrev bound38p1 (times : Nat) : Prop := 4 ≤ times

/-- 제38조제2항. 기본권교육 및 성인지교육등 중 수치 기준 ‘1회 이상’. -/
abbrev bound38p2 (times : Nat) : Prop := 1 ≤ times

/-- 제38조제6항. 기본권교육 및 성인지교육등 중 수치 기준 ‘2년마다’. -/
abbrev bound38p6 (years : Nat) : Prop := years = 2

/-- 제39조제3항. 의견 건의 중 수치 기준 ‘14일 이내’. -/
abbrev bound39p3 (days : Nat) : Prop := days ≤ 14

/-- 제41조제4항. 전문상담관 중 수치 기준 ‘3일 이내’. -/
abbrev bound41p4 (days : Nat) : Prop := days ≤ 3

/-- 제41조제5항. 전문상담관 중 각 호의 결합(어느 하나). -/
abbrev items41p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제1항. 초병의 무기사용 등 중 각 호의 결합(어느 하나). -/
abbrev items48p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의2제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev items50s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound52p1_1 (years : Nat) : Prop := years ≤ 3

/-- 제52조제1항. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound52p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제52조제2항. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound52p2_1 (years : Nat) : Prop := years ≤ 1

/-- 제52조제2항. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound52p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

end KoreanLaw.MilitaryService
