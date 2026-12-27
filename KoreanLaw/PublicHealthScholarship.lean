import KoreanLaw.Core

/-! 공중보건장학을 위한 특례법 -/

namespace KoreanLaw.PublicHealthScholarship

/-- 제3조제2항. 보건복지부장관이 1인당 연간 지급액을 정하는 달과 등록금 등 학업 경비 전액 포함. -/
abbrev scholarship (month amountWon educationCostsWon : Nat) : Prop :=
  month = 1 ∧ educationCostsWon ≤ amountWon

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 장학생 정원 및 장학금액 중 ‘매년’의 주기. -/
abbrev annual3p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 조건의 이행 중 ‘2년 이상 5년 이하’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 5

/-- 제6조의2제1항. 직무교육 중 ‘1년 이내’. -/
abbrev bound6s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제2항. 장학금 지급의 정지 또는 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제8조제1항. 지급된 장학금의 국고 반환 중 ‘3년 이내’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제2항. 행정처분 중 ‘5년 이내’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.PublicHealthScholarship
