import KoreanLaw.Core

/-! 한국해양수산연수원법 -/

namespace KoreanLaw.MaritimeTraining

/-- 제3조제1항. 연수원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제15조. 연수원 이외의 자가 한국해양수산연수원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 임원 중 ‘13명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 13

/-- 제18조. 벌칙 중 ‘3년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제19조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MaritimeTraining
