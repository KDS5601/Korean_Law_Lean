import KoreanLaw.Core

/-! 사회적기업 육성법 -/

namespace KoreanLaw.SocialEnterprises

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 사회적기업 육성 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 사회적기업 육성 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제5조제3항. 사회적기업 육성 기본계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조. 실태조사 중 ‘5년마다’. -/
abbrev cycle6 (years : Nat) : Prop :=
  years = 5

/-- 제8조제1항. 사회적기업의 인증 요건 및 인증 절차 중 각 호의 결합(모두). -/
abbrev allItems8p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제8조제1항제7호. 사회적기업의 인증 요건 및 인증 절차 중 ‘3분의 2 이상’. -/
abbrev ratio8p1i7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제1항제9호. 정관등 중 ‘3분의 2 이상’. -/
abbrev ratio9p1i9 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제2항. 정관등 중 ‘14일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제16조의2제1항. 사회적기업의 날 중 ‘매년’의 주기. -/
abbrev annual16s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조의4제3항. 사회적기업 공제사업 중 각 호의 결합(모두). -/
abbrev allItems16s4p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제18조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조. 벌칙 중 ‘3년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SocialEnterprises
