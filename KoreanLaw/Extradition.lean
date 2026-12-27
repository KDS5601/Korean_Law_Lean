import KoreanLaw.Core

/-! 범죄인 인도법 -/

namespace KoreanLaw.Extradition

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 인도범죄 중 ‘1년 이상’. -/
abbrev bound6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제7조. 절대적 인도거절 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조. 임의적 인도거절 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조. 인도가 허용된 범죄 외의 범죄에 대한 처벌 금지에 관한 보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제3호. 인도가 허용된 범죄 외의 범죄에 대한 처벌 금지에 관한 보증 중 ‘45일 이내’. -/
abbrev bound10i3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제13조제2항. 인도심사청구 중 ‘3일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제14조제2항. 법원의 인도심사 중 ‘2개월 이내’. -/
abbrev bound14p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제23조제2항. 인도구속의 집행정지와 효력 상실 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제6항. 인도구속의 집행정지와 효력 상실 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 검사의 조치사항 중 ‘2개월 이내’. -/
abbrev bound30 (months : Nat) : Prop :=
  months ≤ 2

/-- 제31조제2항. 긴급인도구속에 대한 인도구속의 준용 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제2항제2호. 긴급인도구속에 대한 인도구속의 준용 중 ‘2개월 이내’. -/
abbrev bound31p2i2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제32조제1항. 범죄인의 석방 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.Extradition
