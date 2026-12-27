import KoreanLaw.Core

/-! 퇴직교원 평생교육활동 지원법 -/

namespace KoreanLaw.RetiredEducators

/-- 제8조제3항. 대의원의 제2항 요청에 따른 회장의 회의 소집 기한. -/
abbrev meeting (delegatesRequested convened : Prop) (daysFromRequest : Nat) : Prop :=
  delegatesRequested → convened ∧ daysFromRequest ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 총회의 소집 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 총회의 소집 중 ‘3분의 1 이상’. -/
abbrev ratio8p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제8조제3항. 총회의 소집 중 ‘15일 이내’. -/
abbrev bound8p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제10조제1항. 총회 의결의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 총회 의결의 특례 중 ‘3분의 2 이상’. -/
abbrev ratio10p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제11조제2항. 총회의 의사록 중 ‘5명 이상’. -/
abbrev bound11p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제13조제1항제2호. 본부의 임원 중 ‘3명 이상 5명 이내’. -/
abbrev bound13p1i2 (people : Nat) : Prop :=
  people ≥ 3 ∧ people ≤ 5

/-- 제13조제1항제4호. 본부의 임원 중 ‘15명 이상 30명 이내’. -/
abbrev bound13p1i4 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 30

end KoreanLaw.RetiredEducators
