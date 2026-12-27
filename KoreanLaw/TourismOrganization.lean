import KoreanLaw.Core

/-! 한국관광공사법 -/

namespace KoreanLaw.TourismOrganization

/-- 제5조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제6조. 공사 이외의 자가 한국관광공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 자본금 중 ‘2분의 1 이상’. -/
abbrev ratio4p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제13조제1항제2호. 손익금의 처리 중 ‘10분의 1 이상’. -/
abbrev ratio13p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제18조. 벌칙 중 ‘2년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제19조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.TourismOrganization
