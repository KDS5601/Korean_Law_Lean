import KoreanLaw.Core

/-! 기초학력 보장법 -/

namespace KoreanLaw.BasicEducation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기초학력 보장 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기초학력 보장 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 기초학력 보장 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 기초학력 보장위원회의 설치 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제2항. 기초학력지원센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.BasicEducation
