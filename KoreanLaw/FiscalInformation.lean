import KoreanLaw.Core

/-! 한국재정정보원법 -/

namespace KoreanLaw.FiscalInformation

/-- 제3조. 한국재정정보원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제18조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
한국재정정보원의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제1항. 임원 중 ‘7명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 7

/-- 제8조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조. 벌칙 중 ‘2년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.FiscalInformation
