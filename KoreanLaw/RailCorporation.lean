import KoreanLaw.Core

/-! 한국철도공사법 -/

namespace KoreanLaw.RailCorporation

/-- 제5조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제8조의2. 공사 이외의 자가 한국철도공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제17조제2항. 자료제공의 요청. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제1항제2호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio10p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제10조제1항제3호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio10p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제11조제5항. 사채의 발행 등 중 ‘2개월 이내’. -/
abbrev bound11p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제14조제1항. 국유재산의 무상대부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 자료제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조. 벌칙 중 ‘2년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제20조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RailCorporation
