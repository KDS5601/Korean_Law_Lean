import KoreanLaw.Core

/-! 군용물 등 범죄에 관한 특별조치법 -/

namespace KoreanLaw.MilitaryGoodsCrimes

/-- 제4조제1항. 열거한 군용 장소 침입의 선택형과 상한. -/
abbrev penalty (prison fine : Prop) (years won : Nat) : Prop :=
  (prison ∧ years ≤ 5) ∨ (fine ∧ won ≤ 10000000)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2항. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조제1항. 군용물범죄에 대한 형의 가중 중 ‘1년 이상’. -/
abbrev bound3p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제3조제2항. 군용물범죄에 대한 형의 가중 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제2항제2호. 군용물범죄에 대한 형의 가중 중 ‘1천만원 이상’(원 단위). -/
abbrev amount3p2i2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제3조제3항. 군용물범죄에 대한 형의 가중 중 ‘10년 이하’. -/
abbrev bound3p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제3조제3항. 군용물범죄에 대한 형의 가중 중 ‘3천만원 이하’(원 단위). -/
abbrev amount3p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제4조제1항. 군용시설 등에의 침입 중 ‘5년 이하’. -/
abbrev bound4p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제4조제1항. 군용시설 등에의 침입 중 ‘1천만원 이하’(원 단위). -/
abbrev amount4p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MilitaryGoodsCrimes
