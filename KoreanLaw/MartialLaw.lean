import KoreanLaw.Core

/-! 계엄법 -/

namespace KoreanLaw.MartialLaw

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조의2제2항. 재산의 파괴 또는 소각에 대한 보상 중 ‘10일 이상’. -/
abbrev bound9s2p2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제9조의5. 공탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 비상계엄하의 군사법원 재판권 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제14조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제14조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound14p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound14p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount14p4 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MartialLaw
