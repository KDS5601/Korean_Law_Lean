import KoreanLaw.Core

/-! 한국원자력안전기술원법 -/

namespace KoreanLaw.NuclearInstitute

/-- 제3조제1항. 안전기술원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제20조. 안전기술원 이외의 자가 한국원자력안전기술원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제22조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
안전기술원의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제9조제1항. 임원 중 ‘11명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제9조의2제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제1항제4호. 결격사유 중 ‘3년 이내’. -/
abbrev bound9s2p1i4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제9조의2제1항제4호. 결격사유 중 ‘1천만원 이상’(원 단위). -/
abbrev amount9s2p1i4 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제9조의2제3항. 결격사유 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio10p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제18조제2항. 사업 및 결산보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제3항. 사업 및 결산보고 중 ‘2개월 이내’. -/
abbrev bound18p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제23조. 벌칙 중 ‘3년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.NuclearInstitute
