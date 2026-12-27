import KoreanLaw.Core

/-! 한국도로교통공단법 -/

namespace KoreanLaw.RoadAuthority

/-- 제3조제1항. 공단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제18조. 공단 이외의 자가 한국도로교통공단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제8조. 임원 중 ‘11명 이내’. -/
abbrev bound8 (people : Nat) : Prop :=
  people ≤ 11

/-- 제20조. 벌칙 중 ‘2년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RoadAuthority
