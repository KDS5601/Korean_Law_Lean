import KoreanLaw.Core

/-! 한국산업인력공단법 -/

namespace KoreanLaw.WorkforceDevelopment

/-- 제18조제2항. 예산 확정 및 변경 후 운영계획의 의결과 장관 제출기한. -/
abbrev operationPlan (voted prepared submitted : Prop) (months : Nat) : Prop :=
  voted ∧ prepared ∧ submitted ∧ months ≤ 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제7조제4항. 임원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio12p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제18조제2항. 예산의 편성 등 중 ‘2개월 이내’. -/
abbrev bound18p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제27조. 벌칙 중 ‘2년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.WorkforceDevelopment
