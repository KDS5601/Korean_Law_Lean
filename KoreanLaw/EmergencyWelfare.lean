import KoreanLaw.Core

/-! 긴급복지지원법 -/

namespace KoreanLaw.EmergencyWelfare

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제7조제3항. 지원요청 및 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제7조의2제1항. 위기상황의 발굴 중 ‘1회 이상’. -/
abbrev bound7s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제12조제2항. 긴급지원심의위원회 중 ‘15명 이내’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제12조제3항. 긴급지원심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제3항. 긴급지원심의위원회 중 ‘2분의 1 이상’. -/
abbrev ratio12p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제16조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 이의신청 중 ‘10일 이내’. -/
abbrev bound16p1n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제16조제2항. 이의신청 중 ‘15일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제19조. 벌칙 중 ‘3년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.EmergencyWelfare
