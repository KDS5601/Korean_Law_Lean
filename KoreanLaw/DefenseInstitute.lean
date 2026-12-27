import KoreanLaw.Core

/-! 한국국방연구원법 -/

namespace KoreanLaw.DefenseInstitute

/-- 제2조제2항. 연구원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제11조. 이 조항이 열거한 대상자를 형법 제129조부터 제132조까지 적용할 때의 공무원 의제에 한정한다. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems3p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제19조. 벌칙 중 ‘5년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 5

/-- 제19조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제20조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DefenseInstitute
