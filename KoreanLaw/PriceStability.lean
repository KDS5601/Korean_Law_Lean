import KoreanLaw.Core

/-! 물가안정에 관한 법률 -/

namespace KoreanLaw.PriceStability

/-- 제18조제2항. 이의신청을 받은 날부터 신청인에게 결과를 통지할 기한. -/
abbrev objection (received notified : Prop) (days : Nat) : Prop :=
  received → notified ∧ days ≤ 10

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 긴급수급조정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제1항. 긴급수급조정조치 중 ‘5개월 이내’. -/
abbrev bound6p1 (months : Nat) : Prop :=
  months ≤ 5

/-- 제18조제2항. 이의신청 특례 중 ‘10일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제25조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제26조. 벌칙 중 ‘3년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제28조. 벌칙 중 ‘2년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.PriceStability
