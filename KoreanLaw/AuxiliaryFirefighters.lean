import KoreanLaw.Core

/-! 의무소방대설치법 -/

namespace KoreanLaw.AuxiliaryFirefighters

/-- 제5조제2항. 영창의 장소와 기간. -/
abbrev detention (fireBrigade otherDetentionFacility detained : Prop) (days : Nat) : Prop :=
  (fireBrigade ∨ otherDetentionFacility) ∧ detained ∧ days ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 의무소방원의 임용 및 추천 중 ‘18세 이상’. -/
abbrev bound3p2 (age : Nat) : Prop :=
  age ≥ 18

/-- 제3조의2. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제2항. 징계 중 ‘15일 이내’. -/
abbrev bound5p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제5조제3항. 징계 중 ‘15일 이내’. -/
abbrev bound5p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제9조제1항. 벌칙 중 ‘1년 이상 7년 이하’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 7

/-- 제9조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound9p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제4항. 벌칙 중 ‘2년 이하’. -/
abbrev bound9p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound9p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제6항. 벌칙 중 ‘1년 이하’. -/
abbrev bound9p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조제2항. 벌칙 중 ‘1년 이상’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound10p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제10조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound10p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제4항제1호. 벌칙 중 ‘2년 이하’. -/
abbrev bound10p4i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조제4항제2호. 벌칙 중 ‘3년 이하’. -/
abbrev bound10p4i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제4항제3호. 벌칙 중 ‘2년 이하’. -/
abbrev bound10p4i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조제4항제4호. 벌칙 중 ‘3년 이하’. -/
abbrev bound10p4i4 (years : Nat) : Prop :=
  years ≤ 3

end KoreanLaw.AuxiliaryFirefighters
