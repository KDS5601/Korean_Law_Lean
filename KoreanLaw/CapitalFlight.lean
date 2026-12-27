import KoreanLaw.Core

/-! 국내재산 도피 방지법 -/

namespace KoreanLaw.CapitalFlight

/-- 제1조. 금지되는 재산도피 목적의 직접ㆍ간접 이동. -/
abbrev prohibitedTransfer (flightPurpose domesticAssets abroad northOfLine transferred
    causedTransfer : Prop) : Prop :=
  flightPurpose ∧ domesticAssets ∧ (abroad ∨ northOfLine) ∧ (transferred ∨ causedTransfer)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 벌칙 중 ‘10년 이하’. -/
abbrev bound2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제2조. 벌칙 중 ‘3배 이하’. -/
abbrev bound2n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제3조. 적용 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare4 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.CapitalFlight
