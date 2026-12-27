import KoreanLaw.Core

/-! 어린이 식생활안전관리 특별법 -/

namespace KoreanLaw.ChildNutrition

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제3항제2호. 우수판매업소 지정 등 중 ‘1년 이내’. -/
abbrev bound7p3i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제3항제3호. 우수판매업소 지정 등 중 ‘3년 이내’. -/
abbrev bound7p3i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조제3항제3호. 우수판매업소 지정 등 중 ‘1년 이상’. -/
abbrev bound7p3i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조제2항. 고열량ㆍ저영양 식품 등의 판매 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제5항. 품질인증의 신청 및 심사 중 ‘15일 이내’. -/
abbrev bound15p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제17조. 부정행위의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 품질인증 취소 및 표시변경 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6

/-- 제18조제2항. 품질인증 취소 및 표시변경 명령 등 중 ‘6개월 이내’. -/
abbrev bound18p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조의4제2항. 어린이급식관리지원센터 등에 대한 감독ㆍ지도 중 ‘1회 이상’. -/
abbrev bound21s4p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제21조의4제2항. 어린이급식관리지원센터 등에 대한 감독ㆍ지도 중 ‘매년’의 주기. -/
abbrev annual21s4p2 (years : Nat) : Prop :=
  years = 1

/-- 제22조제1항. 영양사 고용 등의 특례 중 ‘100명 미만’. -/
abbrev bound22p1 (people : Nat) : Prop :=
  people < 100

/-- 제25조제3항. 어린이식생활안전관리위원회 중 ‘30명 이내’. -/
abbrev bound25p3 (people : Nat) : Prop :=
  people ≤ 30

/-- 제25조제5항. 어린이식생활안전관리위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제1항. 어린이 식생활 안전관리종합계획 수립 중 ‘3년마다’. -/
abbrev cycle26p1 (years : Nat) : Prop :=
  years = 3

/-- 제26조제2항. 어린이 식생활 안전관리종합계획 수립 중 각 호의 결합(모두). -/
abbrev allItems26p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제26조제3항. 어린이 식생활 안전관리종합계획 수립 중 ‘매년’의 주기. -/
abbrev annual26p3 (years : Nat) : Prop :=
  years = 1

/-- 제26조의2제1항. 실태조사 등 중 ‘3년마다’. -/
abbrev cycle26s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제29조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제29조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조제2항. 과태료 중 ‘600만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제29조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount29p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제29조제4항. 과태료 중 ‘30만원 이하’(원 단위). -/
abbrev amount29p4 (won : Nat) : Prop :=
  won ≤ 300000

end KoreanLaw.ChildNutrition
