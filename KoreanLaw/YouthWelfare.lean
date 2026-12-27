import KoreanLaw.Core

/-! 청소년복지 지원법 -/

namespace KoreanLaw.YouthWelfare

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle2s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제2조의2제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation2s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조제2항. 청소년의 우대 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제1항. 청소년증 중 ‘9세 이상 18세 이하’. -/
abbrev bound4p1 (age : Nat) : Prop :=
  age ≥ 9 ∧ age ≤ 18

/-- 제12조의2제2항. 위기청소년통합지원정보시스템의 구축 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제12조의2제3항. 위기청소년통합지원정보시스템의 구축 및 운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 특별지원의 신청 및 선정 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조. 이주배경청소년에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의5제1항. 청소년부모에 대한 교육지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 예방적ㆍ회복적 보호지원의 실시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 예방적ㆍ회복적 보호지원의 실시 등 중 ‘6개월 이내’. -/
abbrev bound19p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems23p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제26조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound26p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제32조의2제2항. 가정 밖 청소년의 청소년쉼터 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 시설개선, 사업정지, 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제1항. 시설개선, 사업정지, 폐쇄 등 중 ‘1개월 이내’. -/
abbrev bound35p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제43조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제43조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound43p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제3항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound43p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제44조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare44 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제45조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제45조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제45조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount45p3 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.YouthWelfare
