import KoreanLaw.Core

/-! 가상자산 이용자 보호 등에 관한 법률 -/

namespace KoreanLaw.VirtualAssets

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제4항. 예치금의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 불공정거래행위 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조제2항. 불공정거래행위 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제5항. 불공정거래행위 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 가상자산사업자에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제2항제1호. 가상자산사업자에 대한 조치 중 ‘6개월 이내’. -/
abbrev bound15p2i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항. 불공정거래행위에 대한 과징금 중 ‘40억원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 4000000000

/-- 제19조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 벌칙 중 ‘1년 이상’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제1항. 벌칙 중 ‘3배 이상 5배 이하’. -/
abbrev bound19p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 3 ∧ multiple ≤ 5

/-- 제19조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제19조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제19조제2항. 벌칙 중 ‘3배 이상 5배 이하’. -/
abbrev bound19p2n2 (multiple : Nat) : Prop :=
  multiple ≥ 3 ∧ multiple ≤ 5

/-- 제19조제2항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제19조제3항. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount19p3 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제19조제3항제1호. 벌칙 중 ‘5년 이상’. -/
abbrev bound19p3i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제19조제3항제1호. 벌칙 중 ‘50억원 이상’(원 단위). -/
abbrev amount19p3i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제19조제3항제2호. 벌칙 중 ‘3년 이상’. -/
abbrev bound19p3i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제19조제3항제2호. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount19p3i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제19조제3항제2호. 벌칙 중 ‘50억원 미만’(원 단위). -/
abbrev amount19p3i2n2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제19조제4항. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount19p4 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제19조제4항제1호. 벌칙 중 ‘3년 이상’. -/
abbrev bound19p4i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제19조제4항제1호. 벌칙 중 ‘50억원 이상’(원 단위). -/
abbrev amount19p4i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제19조제4항제2호. 벌칙 중 ‘2년 이상’. -/
abbrev bound19p4i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제19조제4항제2호. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount19p4i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제19조제4항제2호. 벌칙 중 ‘50억원 미만’(원 단위). -/
abbrev amount19p4i2n2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제19조제5항. 벌칙 중 ‘10년 이하’. -/
abbrev bound19p5 (years : Nat) : Prop :=
  years ≤ 10

/-- 제21조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare21 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제22조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제22조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 100000000

end KoreanLaw.VirtualAssets
