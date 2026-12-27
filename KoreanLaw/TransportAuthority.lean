import KoreanLaw.Core

/-! 한국교통안전공단법 -/

namespace KoreanLaw.TransportAuthority

/-- 제3조제1항. 공단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제29조. 공단 이외의 자가 한국교통안전공단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 임원 중 ‘13명 이하’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 13

/-- 제32조. 벌칙 중 ‘2년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제33조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.TransportAuthority
