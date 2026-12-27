import KoreanLaw.Core

/-! 한국수자원공사법 -/

namespace KoreanLaw.WaterCorporation

/-- 제5조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제5조의2. 공사 이외의 자가 한국수자원공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제17조의2. 이 조항이 열거한 대상자를 형법 제129조부터 제132조까지 적용할 때의 공무원 의제에 한정한다. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 자본금 및 출자 중 ‘100분의 50 이상’. -/
abbrev ratio4p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제12조제1항제2호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio12p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제12조제1항제3호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio12p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제13조제3항. 사채의 발행 등 중 ‘매년’의 주기. -/
abbrev annual13p3 (years : Nat) : Prop :=
  years = 1

/-- 제40조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제40조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound40p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.WaterCorporation
