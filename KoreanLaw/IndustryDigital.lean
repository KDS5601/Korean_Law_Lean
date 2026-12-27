import KoreanLaw.Core

/-! 산업 디지털 전환 및 인공지능 활용 촉진법 -/

namespace KoreanLaw.IndustryDigital

/-- 제7조제2항. 위원장을 포함한 위원 정원과 정부ㆍ민간 위원의 구성. -/
abbrev composition (government privateMembers chairs : Nat) : Prop :=
  chairs = 1 ∧ 20 ≤ government + privateMembers ∧ government + privateMembers ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 산업 디지털 전환 및 인공지능 활용 종합계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 산업 디지털 전환 및 인공지능 활용 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item5s2 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제4항. 산업 디지털 전환 및 인공지능 활용 종합계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 산업디지털전환및인공지능활용위원회 중 ‘20명 이상 30명 이하’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≥ 20 ∧ people ≤ 30

/-- 제9조제2항. 산업데이터 활용 및 보호 원칙 중 ‘2인 이상’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제17조제2항. 규제개선의 지원 등 중 ‘15일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제17조제3항. 규제개선의 지원 등 중 ‘45일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제17조제3항. 규제개선의 지원 등 중 ‘30일 이내’. -/
abbrev bound17p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제3항. 규제개선 관리 및 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항. 산업디지털전환및인공지능활용지원센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제4항. 산업 디지털 전환 및 인공지능 활용 전문인력의 양성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제4항제3호. 산업 디지털 전환 및 인공지능 활용 전문인력의 양성 등 중 ‘1년 이상’. -/
abbrev bound21p4i3 (years : Nat) : Prop :=
  years ≥ 1

end KoreanLaw.IndustryDigital
