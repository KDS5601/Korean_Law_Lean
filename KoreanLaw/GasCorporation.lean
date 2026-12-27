import KoreanLaw.Core

/-! 한국가스공사법 -/

namespace KoreanLaw.GasCorporation

/-- 제6조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제7조. 공사 이외의 자가 한국가스공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제3항. 투자 등 중 ‘매년’의 주기. -/
abbrev annual12p3 (years : Nat) : Prop :=
  years = 1

/-- 제12조제4항. 투자 등 중 ‘매년’의 주기. -/
abbrev annual12p4 (years : Nat) : Prop :=
  years = 1

/-- 제12조제5항. 투자 등 중 ‘1개월 이내’. -/
abbrev bound12p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조제2호. 이익금의 처리 중 ‘100분의 10 이상’. -/
abbrev ratio13i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제13조제3호. 이익금의 처리 중 ‘100분의 10 이상’. -/
abbrev ratio13i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제16조. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의4. 행정기관의 허가 사항에 관한 협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조. 벌칙 중 ‘2년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제20조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.GasCorporation
