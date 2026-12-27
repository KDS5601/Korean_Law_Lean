import KoreanLaw.Core

/-! 교통약자의 이동편의 증진법 -/

namespace KoreanLaw.AccessibleTransport

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 교통약자 이동편의 증진계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item7s2 ∧ item8 ∧ item9

/-- 제7조의2제2항. 교통약자 이동편의 증진 지원계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제9조. 이동편의시설의 설치 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의2제1항. 승무원 등에 대한 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조의2제5항. 승무원 등에 대한 교육 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 도시철도의 이용 보장 중 ‘10분의 1 이상’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제16조의3제2항. 장애인전용주차구역의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의4제2항. 특별교통수단 운전업무 종사요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조의4제5항. 특별교통수단 운전업무 종사요건 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s4p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조의2제4항. 교통수단 등 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조의6. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조. 시정명령 중 ‘1년 이내’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조의2제1항. 이행강제금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29s2p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조의2제5항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual29s2p5 (years : Nat) : Prop :=
  years = 1

/-- 제31조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제33조제3항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount33p3 (won : Nat) : Prop :=
  won ≤ 200000

end KoreanLaw.AccessibleTransport
