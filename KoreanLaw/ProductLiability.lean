import KoreanLaw.Core

/-! 제조물 책임법 -/

namespace KoreanLaw.ProductLiability

/-- 제6조. 손해배상책임의 배제ㆍ제한 특약 무효와 영업용 재산 손해의 예외. -/
abbrev voidClause (excludes limits forOwnBusiness businessPropertyDamage : Prop) : Prop :=
  (excludes ∨ limits) ∧ ¬(forOwnBusiness ∧ businessPropertyDamage)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 면책사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조. 연대책임 중 ‘2인 이상’. -/
abbrev bound5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제7조제2항. 소멸시효 등 중 ‘10년 이내’. -/
abbrev bound7p2 (years : Nat) : Prop :=
  years ≤ 10

end KoreanLaw.ProductLiability
