import KoreanLaw.Core

/-! 공무원의 노동조합 설립 및 운영 등에 관한 법률 -/

namespace KoreanLaw.OfficialsUnions

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 가입 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의2제3항. 근무시간 면제자 등 중 ‘3년마다’. -/
abbrev cycle7s2p3 (years : Nat) : Prop :=
  years = 3

/-- 제12조제4항. 조정신청 등 중 ‘30일 이내’. -/
abbrev bound12p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제4항. 조정신청 등 중 ‘30일 이내’. -/
abbrev bound12p4n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조. 중재의 개시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 공무원 노동관계 조정위원회의 구성 중 ‘7명 이내’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제16조제1항. 중재재정의 확정 등 중 ‘15일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제18조. 벌칙 중 ‘5년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.OfficialsUnions
