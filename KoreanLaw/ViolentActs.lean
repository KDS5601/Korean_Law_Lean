import KoreanLaw.Core

/-! 폭력행위 등 처벌에 관한 법률 -/

namespace KoreanLaw.ViolentActs

/-- 제4조제3항. 제1항 단체ㆍ집단 가입의 강요 또는 권유에 대한 유기징역 하한. -/
abbrev recruitment (coerced encouraged : Prop) (prisonYears : Nat) : Prop :=
  coerced ∨ encouraged → 2 ≤ prisonYears

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2항. 폭행 등 중 ‘2명 이상’. -/
abbrev bound2p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제2조제3항. 폭행 등 중 ‘2회 이상’. -/
abbrev bound2p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제2조제3항제1호. 폭행 등 중 ‘7년 이하’. -/
abbrev bound2p3i1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제2조제3항제2호. 폭행 등 중 ‘1년 이상 12년 이하’. -/
abbrev bound2p3i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 12

/-- 제2조제3항제3호. 폭행 등 중 ‘2년 이상 20년 이하’. -/
abbrev bound2p3i3 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 20

/-- 제3조제4항. 집단적 폭행 등 중 ‘2회 이상’. -/
abbrev bound3p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제3조제4항제1호. 집단적 폭행 등 중 ‘1년 이상 12년 이하’. -/
abbrev bound3p4i1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 12

/-- 제3조제4항제2호. 집단적 폭행 등 중 ‘2년 이상 20년 이하’. -/
abbrev bound3p4i2 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 20

/-- 제3조제4항제3호. 집단적 폭행 등 중 ‘3년 이상 25년 이하’. -/
abbrev bound3p4i3 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 25

/-- 제4조제1항제1호. 단체 등의 구성ㆍ활동 중 ‘10년 이상’. -/
abbrev bound4p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제4조제1항제2호. 단체 등의 구성ㆍ활동 중 ‘7년 이상’. -/
abbrev bound4p1i2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제4조제1항제3호. 단체 등의 구성ㆍ활동 중 ‘2년 이상’. -/
abbrev bound4p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제4조제2항. 단체 등의 구성ㆍ활동 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제3항. 단체 등의 구성ㆍ활동 중 ‘2년 이상’. -/
abbrev bound4p3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제4조제4항. 단체 등의 구성ㆍ활동 중 ‘3년 이상’. -/
abbrev bound4p4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제5조제2항. 단체 등의 이용ㆍ지원 중 ‘3년 이상’. -/
abbrev bound5p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제7조. 우범자 중 ‘3년 이하’. -/
abbrev bound7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조. 우범자 중 ‘300만원 이하’(원 단위). -/
abbrev amount7 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제9조제1항. 사법경찰관리의 직무유기 중 ‘1년 이상’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제2항. 사법경찰관리의 직무유기 중 ‘2년 이상’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≥ 2

end KoreanLaw.ViolentActs
