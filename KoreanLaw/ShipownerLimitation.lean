import KoreanLaw.Core

/-! 선박소유자 등의 책임제한절차에 관한 법률 -/

namespace KoreanLaw.ShipownerLimitation

/-- 제6조제2항. 즉시항고의 고지ㆍ공고별 기한. -/
abbrev deadline (notified : Prop) (daysFromNotice daysFromPublication : Nat) : Prop :=
  (notified → daysFromNotice ≤ 7) ∧ (¬notified → daysFromPublication ≤ 30)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제20조제1호. 개시결정과 동시에 정하여야 할 사항 중 ‘30일 이상 90일 이내’. -/
abbrev bound20i1 (days : Nat) : Prop :=
  days ≥ 30 ∧ days ≤ 90

/-- 제20조제2호. 개시결정과 동시에 정하여야 할 사항 중 ‘7일 이상 30일 이내’. -/
abbrev bound20i2 (days : Nat) : Prop :=
  days ≥ 7 ∧ days ≤ 30

/-- 제46조제3항. 변경의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제93조제1항. 관리인의 수뢰죄 중 ‘5년 이하’. -/
abbrev bound93p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제93조제1항. 관리인의 수뢰죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount93p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제94조. 뇌물의 제공 등 중 ‘3년 이하’. -/
abbrev bound94 (years : Nat) : Prop :=
  years ≤ 3

/-- 제94조. 뇌물의 제공 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount94 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제95조제1항. 거짓 보고 등 중 ‘1년 이하’. -/
abbrev bound95p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제95조제1항. 거짓 보고 등 중 ‘100만원 이하’(원 단위). -/
abbrev amount95p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ShipownerLimitation
