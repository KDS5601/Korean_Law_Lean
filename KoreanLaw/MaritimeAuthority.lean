import KoreanLaw.Core

/-! 한국해양교통안전공단법 -/

namespace KoreanLaw.MaritimeAuthority

/-- 제4조제1항. 공단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제17조. 공단 이외의 자가 한국해양교통안전공단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제19조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
공단의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 임원 중 ‘11명 이내’. -/
abbrev bound5p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제20조. 벌칙 중 ‘2년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.MaritimeAuthority
