import KoreanLaw.Core

/-! 독서문화진흥법 -/

namespace KoreanLaw.ReadingCulture

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 독서 문화 진흥 기본 계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 독서 문화 진흥 기본 계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제9조제2항. 지역의 독서 문화 진흥 중 ‘1회 이상’. -/
abbrev bound9p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제9조제2항. 지역의 독서 문화 진흥 중 ‘매년’의 주기. -/
abbrev annual9p2 (years : Nat) : Prop :=
  years = 1

/-- 제10조제5항. 학교의 독서 문화 진흥 중 ‘1명 이상’. -/
abbrev bound10p5 (people : Nat) : Prop :=
  people ≥ 1

/-- 제15조. 연차 보고 중 ‘매년’의 주기. -/
abbrev annual15 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.ReadingCulture
