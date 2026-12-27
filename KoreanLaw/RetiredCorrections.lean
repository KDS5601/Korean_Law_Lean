import KoreanLaw.Core

/-! 대한민국재향교정동우회법 -/

namespace KoreanLaw.RetiredCorrections

/-- 제11조제4항. 이사회의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 정관 중 각 호의 결합(모두). -/
abbrev allItems3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제8조제1항. 총회의 소집 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 총회의 소집 중 ‘3분의 1 이상’. -/
abbrev ratio8p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제8조제3항. 총회의 소집 중 ‘15일 이내’. -/
abbrev bound8p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제9조. 회의 및 의사 중 ‘3분의 2 이상’. -/
abbrev ratio9 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제10조제2항. 총회의 의사록 중 ‘5명 이상’. -/
abbrev bound10p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제12조제1항제4호. 본부 임원 중 ‘15명 이상 30명 이하’. -/
abbrev bound12p1i4 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 30

end KoreanLaw.RetiredCorrections
