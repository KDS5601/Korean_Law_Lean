import KoreanLaw.Core

/-! 한국해양과학기술원법 -/

namespace KoreanLaw.OceanInstitute

/-- 제3조제1항. 해양과기원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제26조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
해양과기원의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제11조제2항. 국유ㆍ공유재산의 사용허가ㆍ대부 등의 특례 중 ‘20년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제11조제4항. 국유ㆍ공유재산의 사용허가ㆍ대부 등의 특례 중 ‘20년 이내’. -/
abbrev bound11p4 (years : Nat) : Prop :=
  years ≤ 20

/-- 제14조제3항. 사업계획서 등의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조. 벌칙 중 ‘3년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.OceanInstitute
