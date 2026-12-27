import KoreanLaw.Core

/-! 한국부동산원법 -/

namespace KoreanLaw.RealtyBoard

/-- 제5조. 한국부동산원 주식출자금 납입 시기·방법을 정하는 주체. -/
abbrev paymentTerms (governmentContributes : Bool) (byMinister byDecree : Prop) : Prop :=
  if governmentContributes then byMinister else byDecree

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제9조제1항. 임직원 등 중 ‘5명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제9조제1항. 임직원 등 중 ‘6명 이내’. -/
abbrev bound9p1n2 (people : Nat) : Prop :=
  people ≤ 6

/-- 제14조제1항제2호. 손익금의 처리 중 ‘100분의 10 이상’. -/
abbrev ratio14p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제15조제3항. 사채의 발행 등 중 ‘매년’의 주기. -/
abbrev annual15p3 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 자료의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조. 벌칙 중 ‘2년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RealtyBoard
