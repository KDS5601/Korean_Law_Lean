import KoreanLaw.Core

/-! 인터넷주소자원에 관한 법률 -/

namespace KoreanLaw.InternetAddresses

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제3항. 인터넷주소정책위원회 중 ‘20명 이내’. -/
abbrev bound6p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제6조제4항. 인터넷주소정책위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조제4항제3호. 인터넷주소정책위원회 중 ‘10년 이상’. -/
abbrev bound6p4i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제4항제4호. 인터넷주소정책위원회 중 ‘10년 이상’. -/
abbrev bound6p4i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제4항제5호. 인터넷주소정책위원회 중 ‘10년 이상’. -/
abbrev bound6p4i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제16조제2항. 인터넷주소분쟁조정위원회의 설치 및 구성 중 ‘30명 이내’. -/
abbrev bound16p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제17조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제2항. 분쟁의 조정 중 ‘14일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제18조제4항. 분쟁의 조정 중 ‘7일 이내’. -/
abbrev bound18p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제4항. 분쟁의 조정 중 ‘14일 이내’. -/
abbrev bound18p4n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제18조의2제1항. 판단기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 조정의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제25조. 벌칙 중 ‘1년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.InternetAddresses
