import KoreanLaw.Core

/-! 전자조달의 이용 및 촉진에 관한 법률 -/

namespace KoreanLaw.ElectronicProcurement

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제2항. 전자조달시스템의 구축ㆍ운용 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제2항. 수요기관 외의 자의 전자조달시스템 이용 및 활용 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조. 지원센터의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조. 지원센터의 지정 취소 중 ‘6개월 이내’. -/
abbrev bound24 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제2호. 지원센터의 지정 취소 중 ‘2년 이상’. -/
abbrev bound24i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제25조제1항. 전자조달시스템의 이용수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제27조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조. 벌칙 중 ‘5년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조. 벌칙 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.ElectronicProcurement
