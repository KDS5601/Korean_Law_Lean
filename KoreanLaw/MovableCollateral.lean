import KoreanLaw.Core

/-! 동산ㆍ채권 등의 담보에 관한 법률 -/

namespace KoreanLaw.MovableCollateral

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 동산담보권의 목적물 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조. 등기신청의 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조. 신청의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제50조제1항. 말소등기 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조제2항. 등기관의 조치 중 ‘3일 이내’. -/
abbrev bound55p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제64조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조. 벌칙 중 ‘2년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MovableCollateral
