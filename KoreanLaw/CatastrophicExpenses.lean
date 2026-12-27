import KoreanLaw.Core

/-! 재난적의료비 지원에 관한 법률 -/

namespace KoreanLaw.CatastrophicExpenses

/-- 제9조제2항. 제1항 기준 충족 또는 장관의 필요성 인정에 따른 충족 간주. -/
abbrev meetsCriteria (ordinaryCriteria ministerRecognizesNeed : Prop) : Prop :=
  ordinaryCriteria ∨ ministerRecognizesNeed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제2항. 지급결정 등 중 ‘30일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제2항. 지급결정 등 중 ‘60일 이내’. -/
abbrev bound12p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제15조. 지급제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 부당이득의 징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 이의신청 중 ‘90일 이내’. -/
abbrev bound23p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제28조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제28조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.CatastrophicExpenses
