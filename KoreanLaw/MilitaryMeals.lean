import KoreanLaw.Core

/-! 군급식기본법 -/

namespace KoreanLaw.MilitaryMeals

/-- 제3조제2항. 국가의 임무 중 주기 ‘매년’. -/
def intervalYears3p2 : Nat := 1

/-- 제5조제1항. 군급식위원회. -/
abbrev committees (defenseMinister jointCommittee divisionAndHigherCommittees : Prop) : Prop :=
  defenseMinister → jointCommittee ∧ divisionAndHigherCommittees

/-- 제6조제1항. 군급식시설ㆍ설비. -/
abbrev facilities (militaryUnit necessaryFacilities necessaryEquipment : Prop) : Prop :=
  militaryUnit → necessaryFacilities ∧ necessaryEquipment

/-- 제11조제1항. 품질 및 안전을 위한 준수사항 중 각 호의 결합(어느 하나). -/
abbrev items11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 군급식 실태조사 중 주기 ‘매년’. -/
def intervalYears12p1 : Nat := 1

/-- 제16조제1항. 벌칙 중 수치 기준 ‘7년 이하’. -/
abbrev bound16p1_1 (years : Nat) : Prop := years ≤ 7

/-- 제16조제1항. 벌칙 중 수치 기준 ‘1억원 이하’. -/
abbrev bound16p1_2 (hundredMillionWon : Nat) : Prop := hundredMillionWon ≤ 1

/-- 제16조제2항. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound16p2_1 (years : Nat) : Prop := years ≤ 5

/-- 제16조제2항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound16p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제16조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items16p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제3항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound16p3_1 (years : Nat) : Prop := years ≤ 3

/-- 제16조제3항. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound16p3_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제18조제1항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound18p1 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제18조제2항. 과태료 중 수치 기준 ‘300만원 이하’. -/
abbrev bound18p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

end KoreanLaw.MilitaryMeals
