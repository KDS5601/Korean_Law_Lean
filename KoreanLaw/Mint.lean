import KoreanLaw.Core

/-! 한국조폐공사법 -/

namespace KoreanLaw.Mint

/-- 제5조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제6조. 공사 이외의 자가 한국조폐공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제15조제1항제2호. 손익금의 처리 중 ‘10분의 1 이상’. -/
abbrev ratio15p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제16조. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조. 임원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 벌칙 중 ‘5년 이상’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제19조제2항. 벌칙 중 ‘5년 이상’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제19조제3항. 벌칙 중 ‘3년 이상’. -/
abbrev bound19p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제19조제4항. 벌칙 중 ‘2년 이상’. -/
abbrev bound19p4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제20조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제20조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제20조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound20p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound20p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제21조. 벌칙 중 ‘3년 이하’. -/
abbrev bound21 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제21조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound21s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제22조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제23조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Mint
