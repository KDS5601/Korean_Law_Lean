import KoreanLaw.Core

/-! 영해 및 접속수역법 -/

namespace KoreanLaw.TerritorialSea

/-- 제1조. 기선 바깥 영해의 원칙적 한계와 대통령령으로 따로 정한 수역의 상한을 해리로 표시. -/
abbrev territorialLimit (designated : Prop) (limitMiles : Nat) : Prop :=
  (¬designated → limitMiles = 12) ∧ (designated → limitMiles ≤ 12)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제8조제1항. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount8p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제8조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound8p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제8조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount8p2 (won : Nat) : Prop :=
  won ≤ 100000000

end KoreanLaw.TerritorialSea
