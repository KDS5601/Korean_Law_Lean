import KoreanLaw.Core

/-! 경제사회노동위원회법 -/

namespace KoreanLaw.LaborCouncil

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 위원회의 회의 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항제2호. 위원회의 회의 중 ‘3분의 1 이상’. -/
abbrev ratio7p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제7조제3항. 위원회의 회의 중 ‘3분의 2 이상’. -/
abbrev ratio7p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제7조제3항. 위원회의 회의 중 ‘3분의 2 이상’. -/
abbrev ratio7p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제7조제4항. 위원회의 회의 중 ‘2분의 1 이상’. -/
abbrev ratio7p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제8조제2항. 운영위원회 중 ‘10명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 10

end KoreanLaw.LaborCouncil
