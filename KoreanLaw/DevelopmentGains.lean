import KoreanLaw.Core

/-! 개발이익 환수에 관한 법률 -/

namespace KoreanLaw.DevelopmentGains

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 대상 사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제6조제2항. 납부 의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 부과 제외 및 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제3항. 부과 제외 및 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항제1호. 기준 시점 중 ‘5년 이내’. -/
abbrev bound9p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제9조제1항제1호. 기준 시점 중 ‘2년 이상’. -/
abbrev bound9p1i1n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제14조제1항. 부담금의 결정ㆍ부과 중 ‘5개월 이내’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≤ 5

/-- 제17조제2항. 시효 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 시효 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 납부 중 ‘6개월 이내’. -/
abbrev bound18p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제1항. 납부 기일 전 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제20조제1항. 납부의 연기 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조제3항. 납부의 연기 및 분할 납부 중 ‘1년 이상’. -/
abbrev bound20p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제21조제1항. 납부 독촉 및 가산금 중 ‘10일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제23조제1항. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항. 자료의 통보 중 ‘15일 이내’. -/
abbrev bound25p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제25조제2항. 자료의 통보 중 ‘15일 이내’. -/
abbrev bound25p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제28조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제1항. 벌칙 중 ‘3배 이하’. -/
abbrev bound28p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제29조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.DevelopmentGains
