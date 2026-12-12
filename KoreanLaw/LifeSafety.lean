import KoreanLaw.Core

/-! 생명안전기본법 -/

namespace KoreanLaw.LifeSafety

/-- 제5조제1항. 피해자의 권리. -/
abbrev rescue (victim safetyAccident rightToPromptAndAppropriateRescue : Prop) : Prop :=
  victim ∧ safetyAccident → rightToPromptAndAppropriateRescue

/-- 제9조제3항. 국민생명안전위원회 중 수치 기준 ‘40명 이내’. -/
abbrev bound9p3 (people : Nat) : Prop := people ≤ 40

/-- 제10조제1항. 생명안전종합계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound10p1 (years : Nat) : Prop := years = 5

/-- 제10조제3항. 생명안전종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items10p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제18조제3항. 안전사고에 대한 독립적 조사 등 중 각 호의 결합(어느 하나). -/
abbrev items18p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 조사위원회의 구성 및 운영 등 중 수치 기준 ‘15명 이내’. -/
abbrev bound19p1_1 (people : Nat) : Prop := people ≤ 15

/-- 제19조제1항. 조사위원회의 구성 및 운영 등 중 수치 기준 ‘3명 이내’. -/
abbrev bound19p1_2 (people : Nat) : Prop := people ≤ 3

/-- 제19조제2항. 조사위원회의 구성 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev items19p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제19조제5항. 조사위원회의 구성 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev items19p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제2항. 지원체계의 확립 등 중 각 호의 결합(어느 하나). -/
abbrev items23p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound25_1 (years : Nat) : Prop := years ≤ 5

/-- 제25조. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound25_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

end KoreanLaw.LifeSafety
