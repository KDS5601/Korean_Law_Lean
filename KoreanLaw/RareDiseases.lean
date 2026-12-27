import KoreanLaw.Core

/-! 희귀질환관리법 -/

namespace KoreanLaw.RareDiseases

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 희귀질환 극복의 날 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 희귀질환관리종합계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 희귀질환관리종합계획 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조제4항. 희귀질환관리종합계획 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 희귀질환관리위원회 중 ‘15인 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제10조제2항. 희귀질환 등록통계사업 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제3항. 희귀질환전문기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제4항. 희귀질환전문기관의 지정 등 중 ‘2년 이내’. -/
abbrev bound14p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조제4항. 의약품 등 생산 및 판매 지원 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 벌칙 중 ‘3년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.RareDiseases
