import KoreanLaw.Core

/-! 특정범죄신고자 등 보호법 -/

namespace KoreanLaw.CrimeReporters

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제5항. 범죄신고자등보좌인 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제2항. 신원관리카드의 열람 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.CrimeReporters
