import KoreanLaw.Core

/-! 장애인ㆍ고령자 등 주거약자 지원에 관한 법률 -/

namespace KoreanLaw.HousingSupport

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 주거지원계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제10조제1항. 주거약자용 주택의 의무건설 중 ‘100분의 3 이상’. -/
abbrev ratio10p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제15조제1항. 주택개조비용 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제19조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare20 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.HousingSupport
