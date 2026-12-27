import KoreanLaw.Core

/-! 국립농업박물관법 -/

namespace KoreanLaw.AgricultureMuseum

/-- 제3조제1항. 박물관의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제21조. 박물관 이외의 자가 국립농업박물관 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제23조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
박물관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 정관 중 ‘3분의 2 이상’. -/
abbrev ratio4p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제6조제1항. 임원 중 ‘7명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 7

/-- 제9조제1항. 임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio10p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제12조제2항. 국유ㆍ공유재산의 대부ㆍ사용 등 중 ‘20년 이내’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제13조제3항. 사업연도와 사업계획서 등 중 ‘2개월 이내’. -/
abbrev bound13p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제24조. 벌칙 중 ‘2년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제25조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AgricultureMuseum
