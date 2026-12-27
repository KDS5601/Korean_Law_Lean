import KoreanLaw.Core

/-! 국정감사 및 조사에 관한 법률 -/

namespace KoreanLaw.ParliamentaryInspection

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 국정감사 중 ‘30일 이내’. -/
abbrev bound2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제2조제1항. 국정감사 중 ‘매년’의 주기. -/
abbrev annual2p1 (years : Nat) : Prop :=
  years = 1

/-- 제2조제4항. 국정감사 중 ‘매년’의 주기. -/
abbrev annual2p4 (years : Nat) : Prop :=
  years = 1

/-- 제3조제1항. 국정조사 중 ‘4분의 1 이상’. -/
abbrev ratio3p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제5조제1항. 소위원회 등 중 ‘2명 이상’. -/
abbrev bound5p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제10조제1항. 감사 또는 조사의 방법 중 ‘3분의 1 이상’. -/
abbrev ratio10p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제16조제2항. 감사 또는 조사 결과에 대한 처리 중 ‘90일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 90

end KoreanLaw.ParliamentaryInspection
