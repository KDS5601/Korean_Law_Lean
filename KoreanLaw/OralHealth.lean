import KoreanLaw.Core

/-! 구강보건법 -/

namespace KoreanLaw.OralHealth

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제1항. 구강보건의 날 중 ‘매년’의 주기. -/
abbrev annual4s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 구강보건사업기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제1항. 구강보건사업 세부계획 및 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 구강보건사업 세부계획 및 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 구강건강실태조사 중 ‘3년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 3

/-- 제9조제2항. 구강건강실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.OralHealth
