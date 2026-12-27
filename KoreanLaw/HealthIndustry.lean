import KoreanLaw.Core

/-! 한국보건산업진흥원법 -/

namespace KoreanLaw.HealthIndustry

/-- 제7조제2항. 진흥원 임원 중 원장과 나머지 이사·감사 임기 구별. -/
abbrev tenure (president : Prop) (years : Nat) : Prop :=
  (president → years = 3) ∧ (¬president → years = 2)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 임원 중 ‘11명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제7조제4항. 임원 중 ‘2명 이내’. -/
abbrev bound7p4 (people : Nat) : Prop :=
  people ≤ 2

/-- 제18조. 벌칙 중 ‘2년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.HealthIndustry
