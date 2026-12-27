import KoreanLaw.Core

/-! 항공안전기술원법 -/

namespace KoreanLaw.AviationInstitute

/-- 제3조제1항. 기술원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제18조. 기술원 이외의 자가 항공안전기술원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제20조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
기술원의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 임원 중 ‘8명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 8

/-- 제10조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio10p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제16조제1항. 사업 및 결산 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조. 벌칙 중 ‘2년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제23조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.AviationInstitute
