import KoreanLaw.Core

/-! 국가철도공단법 -/

namespace KoreanLaw.RailAuthority

/-- 제4조제1항. 공단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제34조제2항. 자료 제공의 요청. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제36조의2. 공단 이외의 자가 국가철도공단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 임원 중 ‘13명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 13

/-- 제34조제2항. 자료 제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조. 비밀 누설의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조. 벌칙 중 ‘2년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제40조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RailAuthority
