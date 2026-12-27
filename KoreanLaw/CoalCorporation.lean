import KoreanLaw.Core

/-! 대한석탄공사법 -/

namespace KoreanLaw.CoalCorporation

/-- 제5조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제6조. 공사 이외의 자가 대한석탄공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제1항제2호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio12p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제12조제1항제3호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio12p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제17조. 벌칙 중 ‘2년 이하’. -/
abbrev bound17 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount17 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제18조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.CoalCorporation
