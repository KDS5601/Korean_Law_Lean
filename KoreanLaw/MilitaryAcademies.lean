import KoreanLaw.Core

/-! 사관학교 설치법 -/

namespace KoreanLaw.MilitaryAcademies

/-- 제2조제2항. 대학원 수업연한. -/
abbrev graduate (years : Nat) : Prop :=
  years = 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 입학자격 중 각 호의 결합(모두). -/
abbrev allItems3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제3조제2항. 입학자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.MilitaryAcademies
