import KoreanLaw.Core

/-! 교원의 노동조합 설립 및 운영 등에 관한 법률 -/

namespace KoreanLaw.TeachersUnions

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의2제3항. 근무시간 면제자 등 중 ‘3년마다’. -/
abbrev cycle5s2p3 (years : Nat) : Prop :=
  years = 3

/-- 제9조제3항. 노동쟁의의 조정신청 등 중 ‘30일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조. 중재의 개시 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 중재재정의 확정 등 중 ‘15일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제15조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount15p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제15조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount15p2 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.TeachersUnions
