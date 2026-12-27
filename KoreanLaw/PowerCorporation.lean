import KoreanLaw.Core

/-! 한국전력공사법 -/

namespace KoreanLaw.PowerCorporation

/-- 제7조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제8조. 공사 이외의 자가 한국전력공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 자본금 중 ‘100분의 51 이상’. -/
abbrev ratio4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 51 * base

/-- 제14조제1항제2호. 이익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio14p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제18조. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조. 벌칙 중 ‘2년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제21조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.PowerCorporation
