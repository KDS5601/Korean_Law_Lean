import KoreanLaw.Core

/-! 의무경찰대 설치 및 운영에 관한 법률 -/

namespace KoreanLaw.AuxiliaryPolice

/-- 제5조제2항. 영창 처분의 필요조건. -/
abbrev detention (detentionOrdered leaveRestrictionInsufficient confinementInsufficient
    custodyNecessaryForDiscipline : Prop) : Prop :=
  detentionOrdered → leaveRestrictionInsufficient ∧ confinementInsufficient ∧ custodyNecessaryForDiscipline

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 전환복무 대상자의 추천 중 ‘18세 이상’. -/
abbrev bound3p2 (age : Nat) : Prop :=
  age ≥ 18

/-- 제5조제1항제2호. 징계 중 ‘1개월 이상 3개월 이하’. -/
abbrev bound5p1i2 (months : Nat) : Prop :=
  months ≥ 1 ∧ months ≤ 3

/-- 제5조제1항제3호. 징계 중 ‘15일 이내’. -/
abbrev bound5p1i3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제5조제1항제4호. 징계 중 ‘5일 이내’. -/
abbrev bound5p1i4 (days : Nat) : Prop :=
  days ≤ 5

/-- 제5조제1항제5호. 징계 중 ‘15일 이내’. -/
abbrev bound5p1i5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제9조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제9조제1항. 벌칙 중 ‘5년 이상’. -/
abbrev bound9p1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제9조제2항. 벌칙 중 ‘1년 이상’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound9p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조제3항. 벌칙 중 ‘1년 이상’. -/
abbrev bound9p3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound9p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제4항. 벌칙 중 ‘5년 이하’. -/
abbrev bound9p4n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제9조제5항. 벌칙 중 ‘3년 이하’. -/
abbrev bound9p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제9조제5항. 벌칙 중 ‘5년 이상’. -/
abbrev bound9p5n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제9조제6항. 벌칙 중 ‘1년 이하’. -/
abbrev bound9p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제6항. 벌칙 중 ‘10년 이하’. -/
abbrev bound9p6n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제9조제7항. 벌칙 중 ‘1년 이하’. -/
abbrev bound9p7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제7항. 벌칙 중 ‘7년 이하’. -/
abbrev bound9p7n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제10조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조제1항. 벌칙 중 ‘1년 이상 7년 이하’. -/
abbrev bound10p1n2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 7

/-- 제10조제2항제1호. 벌칙 중 ‘7년 이상’. -/
abbrev bound10p2i1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제10조제2항제1호. 벌칙 중 ‘1년 이상’. -/
abbrev bound10p2i1n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제2항제2호. 벌칙 중 ‘3년 이상’. -/
abbrev bound10p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제10조제2항제2호. 벌칙 중 ‘7년 이하’. -/
abbrev bound10p2i2n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제10조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound10p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제10조제3항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound10p3n2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제10조제4항제1호. 벌칙 중 ‘2년 이하’. -/
abbrev bound10p4i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조제4항제2호. 벌칙 중 ‘3년 이하’. -/
abbrev bound10p4i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제4항제3호. 벌칙 중 ‘2년 이하’. -/
abbrev bound10p4i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조제4항제4호. 벌칙 중 ‘5년 이하’. -/
abbrev bound10p4i4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제10조제5항. 벌칙 중 ‘5년 이하’. -/
abbrev bound10p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제10조제6항. 벌칙 중 ‘10년 이하’. -/
abbrev bound10p6 (years : Nat) : Prop :=
  years ≤ 10

/-- 제10조제7항. 벌칙 중 ‘3년 이상’. -/
abbrev bound10p7 (years : Nat) : Prop :=
  years ≥ 3

end KoreanLaw.AuxiliaryPolice
