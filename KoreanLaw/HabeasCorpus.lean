import KoreanLaw.Core

/-! 인신보호법 -/

namespace KoreanLaw.HabeasCorpus

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 청구의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조. 상소 중 ‘7일 이내’. -/
abbrev bound15 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound18p1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제19조제1항. 심문기일에 출석하지 아니한 경우의 과태료 등 중 ‘500만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제19조제2항. 심문기일에 출석하지 아니한 경우의 과태료 등 중 ‘7일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제20조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.HabeasCorpus
