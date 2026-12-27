import KoreanLaw.Core

/-! 난민법 -/

namespace KoreanLaw.Refugees

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제3항. 출입국항에서 하는 신청 중 ‘7일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제8조제5항. 난민인정 심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제5항제3호. 난민인정 심사 중 ‘1년 이상’. -/
abbrev bound8p5i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조제6항. 난민인정 심사 중 ‘3회 이상’. -/
abbrev bound8p6 (times : Nat) : Prop :=
  times ≥ 3

/-- 제18조제2항. 난민의 인정 등 중 ‘30일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조. 난민인정의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제2항. 신원확인을 위한 보호 중 ‘10일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제21조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제7항. 이의신청 중 ‘6개월 이내’. -/
abbrev bound21p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제2항. 난민인정결정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조제3항. 난민인정결정의 취소 등 중 ‘30일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제2항. 난민위원회의 설치 및 구성 중 ‘15명 이하’. -/
abbrev bound25p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제26조제1항. 위원의 임명 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조. 벌칙 중 ‘1년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Refugees
