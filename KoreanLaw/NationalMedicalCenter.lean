import KoreanLaw.Core

/-! 국립중앙의료원의 설립 및 운영에 관한 법률 -/

namespace KoreanLaw.NationalMedicalCenter

/-- 제3조제1항. 국립중앙의료원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제6조제4항. 이사회의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제25조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
국립중앙의료원의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제6조제4항. 이사회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes6p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제7조제1항. 임원 중 ‘11명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제9조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 원장 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제3항. 원장 중 ‘3분의 2 이상’. -/
abbrev ratio10p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제12조. 감사의 의무 중 ‘매년’의 주기. -/
abbrev annual12 (years : Nat) : Prop :=
  years = 1

/-- 제19조. 결산서의 제출 중 ‘2개월 이내’. -/
abbrev bound19 (months : Nat) : Prop :=
  months ≤ 2

/-- 제26조. 벌칙 중 ‘3년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.NationalMedicalCenter
