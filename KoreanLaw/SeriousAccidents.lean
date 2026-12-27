import KoreanLaw.Core

/-! 중대재해 처벌 등에 관한 법률 -/

namespace KoreanLaw.SeriousAccidents

/-- 제3조. 중대산업재해에 관한 장의 상시 근로자 수에 따른 적용 제외. -/
abbrev excluded (regularWorkers : Nat) (individualOwner responsibleManager : Prop) : Prop :=
  regularWorkers < 5 ∧ (individualOwner ∨ responsibleManager)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용범위 중 ‘5명 미만’. -/
abbrev bound3 (people : Nat) : Prop :=
  people < 5

/-- 제6조제1항. 중대산업재해 사업주와 경영책임자등의 처벌 중 ‘1년 이상’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제6조제1항. 중대산업재해 사업주와 경영책임자등의 처벌 중 ‘10억원 이하’(원 단위). -/
abbrev amount6p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제6조제2항. 중대산업재해 사업주와 경영책임자등의 처벌 중 ‘7년 이하’. -/
abbrev bound6p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제6조제2항. 중대산업재해 사업주와 경영책임자등의 처벌 중 ‘1억원 이하’(원 단위). -/
abbrev amount6p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제6조제3항. 중대산업재해 사업주와 경영책임자등의 처벌 중 ‘5년 이내’. -/
abbrev bound6p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제7조. 중대산업재해의 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare7 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제7조제1호. 중대산업재해의 양벌규정 중 ‘50억원 이하’(원 단위). -/
abbrev amount7i1 (won : Nat) : Prop :=
  won ≤ 5000000000

/-- 제7조제2호. 중대산업재해의 양벌규정 중 ‘10억원 이하’(원 단위). -/
abbrev amount7i2 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제8조제2항. 안전보건교육의 수강 중 ‘5천만원 이하’(원 단위). -/
abbrev amount8p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제10조제1항. 중대시민재해 사업주와 경영책임자등의 처벌 중 ‘1년 이상’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제1항. 중대시민재해 사업주와 경영책임자등의 처벌 중 ‘10억원 이하’(원 단위). -/
abbrev amount10p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제10조제2항. 중대시민재해 사업주와 경영책임자등의 처벌 중 ‘7년 이하’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제10조제2항. 중대시민재해 사업주와 경영책임자등의 처벌 중 ‘1억원 이하’(원 단위). -/
abbrev amount10p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제11조. 중대시민재해의 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare11 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제11조제1호. 중대시민재해의 양벌규정 중 ‘50억원 이하’(원 단위). -/
abbrev amount11i1 (won : Nat) : Prop :=
  won ≤ 5000000000

/-- 제11조제2호. 중대시민재해의 양벌규정 중 ‘10억원 이하’(원 단위). -/
abbrev amount11i2 (won : Nat) : Prop :=
  won ≤ 1000000000

end KoreanLaw.SeriousAccidents
