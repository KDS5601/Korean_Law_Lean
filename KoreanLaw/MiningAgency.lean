import KoreanLaw.Core

/-! 한국광해광업공단법 -/

namespace KoreanLaw.MiningAgency

/-- 제5조제1항. 공단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제18조. 공단 이외의 자가 한국광해광업공단, 한국광해관리공단, 한국광물자원공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제1항제2호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio12p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제12조제1항제3호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio12p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제22조. 벌칙 중 ‘2년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제23조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.MiningAgency
