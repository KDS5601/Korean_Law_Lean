import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국에너지공과대학교법 -/

namespace KoreanLaw.EnergyUniversity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제21조제1항. 설치 선언. -/
def «설치».«교원인사위원회» : Institution .energyUniversity :=
  ⟨"교원인사위원회", "제21조제1항", .required, "한국에너지공대의 교원의 임용 등 인사에 관한 중요 사항을 심의하기 위하여 교원인사위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 한국에너지공대의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제26조. 한국에너지공대 이외의 자가 한국에너지공과대학교 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제29조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
한국에너지공대의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제1항. 임원 중 ‘15명 이하’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제9조제1항제5호. 평의원회 중 ‘3분의 1 이상’. -/
abbrev ratio9p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제9조제2항. 평의원회 중 ‘11명 이상’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≥ 11

/-- 제13조제3항. 사업계획서 등의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제3항. 기금의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제2항. 양성평등을 위한 임용계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle19p2 (years : Nat) : Prop :=
  years = 3

/-- 제19조제2항. 양성평등을 위한 임용계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual19p2 (years : Nat) : Prop :=
  years = 1

/-- 제20조제4항. 교원의 임면 중 ‘15일 이내’. -/
abbrev bound20p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제20조제7항. 교원의 임면 중 ‘30일 이내’. -/
abbrev bound20p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조. 벌칙 중 ‘3년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.EnergyUniversity
