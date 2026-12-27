import KoreanLaw.Core

/-! 학교급식법 -/

namespace KoreanLaw.SchoolMeals

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 학교급식에 관한 기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제2항. 학교급식에 관한 기본계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems3s2p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제3조의2제3항. 학교급식에 관한 기본계획 수립 등 중 ‘매년’의 주기. -/
abbrev annual3s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제4조. 학교급식 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제1항. 영양교사의 배치 등 중 ‘2명 이상’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제9조제2항. 급식에 관한 경비의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제1항. 품질 및 안전을 위한 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제23조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제23조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound23p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제23조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제23조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound23p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare24 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제25조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제25조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SchoolMeals
