import KoreanLaw.Core

/-! 지방공무원 교육훈련법 -/

namespace KoreanLaw.LocalOfficialTraining

/-- 제19조제4항. 제1항 또는 제2항의 교육훈련을 받은 사람에게 부과할 수 있는 복무기간. -/
abbrev service (first second : Prop) (months : Nat) : Prop :=
  (first ∨ second) ∧ months ≤ 6 * 12

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 교육훈련기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 자기개발계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조. 교육훈련계획 수립 중 ‘매년’의 주기. -/
abbrev annual12 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.LocalOfficialTraining
