import KoreanLaw.Core

/-! 한국국제교류재단법 -/

namespace KoreanLaw.KoreaFoundation

/-- 제3조제1항. 재단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제23조. 재단 이외의 자가 한국국제교류재단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제25조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
재단의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제7조제1항. 임원 중 ‘9명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제8조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 벌칙 중 ‘2년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조의2제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount26s2p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.KoreaFoundation
