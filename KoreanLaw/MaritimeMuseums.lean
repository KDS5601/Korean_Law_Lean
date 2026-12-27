import KoreanLaw.Core

/-! 국립해양박물관 등의 설립 및 운영에 관한 법률 -/

namespace KoreanLaw.MaritimeMuseums

/-- 제22조. 박물관 이외의 자가 국립해양박물관ㆍ국립인천해양박물관 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제24조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
박물관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제4조제2항. 정관 중 ‘3분의 2 이상’. -/
abbrev ratio4p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제7조제1항. 임원 중 ‘5명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제10조제1항. 임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio11p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제13조제3항. 사업연도와 사업계획서 등 중 ‘2개월 이내’. -/
abbrev bound13p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제25조. 벌칙 중 ‘2년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.MaritimeMuseums
