import KoreanLaw.Core

/-! 국립소방병원의 설립 및 운영에 관한 법률 -/

namespace KoreanLaw.FireHospital

/-- 제17조. 결산서 회계감사 후 이사회 심의·의결 및 다음 회계연도 개시 후 소방청장 제출. -/
abbrev accounts (audited boardAfterAudit submittedAfterBoard : Prop) (months : Nat) : Prop :=
  audited ∧ boardAfterAudit ∧ submittedAfterBoard ∧ months ≤ 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제1항. 임원 중 ‘9명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제6조제3항. 임원 중 ‘2명 이상’. -/
abbrev bound6p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조제6항. 임원 중 ‘매년’의 주기. -/
abbrev annual6p6 (years : Nat) : Prop :=
  years = 1

/-- 제7조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제2항. 원장 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제3항. 원장 중 ‘3분의 2 이상’. -/
abbrev ratio9p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제11조제4항. 이사회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes11p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제17조. 결산서의 제출 중 ‘2개월 이내’. -/
abbrev bound17 (months : Nat) : Prop :=
  months ≤ 2

/-- 제19조제1항. 관리ㆍ운영의 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 벌칙 중 ‘3년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.FireHospital
