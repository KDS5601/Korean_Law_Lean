import KoreanLaw.Core

/-! 국방첨단과학기술사관학교 설치법 -/

namespace KoreanLaw.DefenseScienceAcademy

/-- 제4조제1항. 학사학위과정의 수업연한. -/
abbrev bachelor (years : Nat) : Prop :=
  years = 4

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 수업연한 중 ‘2년 이상’. -/
abbrev bound4p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제5조제1항. 입학 자격 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제5조제2항. 입학 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제1항. 기초군사훈련 중 ‘12주 이내’. -/
abbrev bound7p1 (weeks : Nat) : Prop :=
  weeks ≤ 12

/-- 제8조제2항. 학위 수여 중 ‘2년 이상’. -/
abbrev bound8p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제11조제3항. 의무복무 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제6항. 의무복무 중 ‘매년’의 주기. -/
abbrev annual11p6 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.DefenseScienceAcademy
