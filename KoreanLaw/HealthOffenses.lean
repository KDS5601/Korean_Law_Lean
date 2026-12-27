import KoreanLaw.Core

/-! 보건범죄 단속에 관한 특별조치법 -/

namespace KoreanLaw.HealthOffenses

/-- 제4조제2항. 제1항의 경우 유해화학물질 제품의 소매가격에 따른 병과 벌금 범위. -/
abbrev additionalFine (retail fine : Nat) : Prop :=
  2 * retail ≤ fine ∧ fine ≤ 5 * retail

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항제1호. 부정식품 제조 등의 처벌 중 ‘5년 이상’. -/
abbrev bound2p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제2조제1항제2호. 부정식품 제조 등의 처벌 중 ‘3년 이상’. -/
abbrev bound2p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제2조제1항제2호. 부정식품 제조 등의 처벌 중 ‘5천만원 이상’(원 단위). -/
abbrev amount2p1i2 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제2조제1항제3호. 부정식품 제조 등의 처벌 중 ‘5년 이상’. -/
abbrev bound2p1i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제2조제2항. 부정식품 제조 등의 처벌 중 ‘2배 이상 5배 이하’. -/
abbrev bound2p2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제3조제1항제1호. 부정의약품 제조 등의 처벌 중 ‘5년 이상’. -/
abbrev bound3p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제3조제1항제2호. 부정의약품 제조 등의 처벌 중 ‘3년 이상’. -/
abbrev bound3p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제3조제1항제2호. 부정의약품 제조 등의 처벌 중 ‘1천만원 이상’(원 단위). -/
abbrev amount3p1i2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제3조제1항제3호. 부정의약품 제조 등의 처벌 중 ‘5년 이상’. -/
abbrev bound3p1i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제3조제2항. 부정의약품 제조 등의 처벌 중 ‘2배 이상 5배 이하’. -/
abbrev bound3p2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제3조의2. 재범자의 특수가중 중 ‘5년 이상’. -/
abbrev bound3s2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제4조제1항제1호. 부정유독물 제조 등의 처벌 중 ‘5년 이상’. -/
abbrev bound4p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제4조제1항제2호. 부정유독물 제조 등의 처벌 중 ‘3년 이상’. -/
abbrev bound4p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제4조제1항제2호. 부정유독물 제조 등의 처벌 중 ‘100만원 이상’(원 단위). -/
abbrev amount4p1i2 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제4조제2항. 부정유독물 제조 등의 처벌 중 ‘2배 이상 5배 이하’. -/
abbrev bound4p2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제5조. 부정의료업자의 처벌 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조. 부정의료업자의 처벌 중 ‘2년 이상’. -/
abbrev bound5 (years : Nat) : Prop :=
  years ≥ 2

/-- 제5조. 부정의료업자의 처벌 중 ‘100만원 이상’(원 단위). -/
abbrev amount5 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제5조. 부정의료업자의 처벌 중 ‘1천만원 이하’(원 단위). -/
abbrev amount5n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제6조. 양벌규정 중 ‘1억원 이하’(원 단위). -/
abbrev amount6 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제6조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare6 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제9조제2항. 상금 등 중 ‘1년 이상’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≥ 1

end KoreanLaw.HealthOffenses
