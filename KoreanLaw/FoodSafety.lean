import KoreanLaw.Core

/-! 식품안전기본법 -/

namespace KoreanLaw.FoodSafety

/-- 제3조제1항. 다른 법률과의 관계. -/
abbrev applicability (foodSafetyMatter specialRuleUnderArticle2Item5 thisActApplies : Prop) : Prop :=
  foodSafetyMatter ∧ ¬ specialRuleUnderArticle2Item5 → thisActApplies

/-- 제5조제1항. 국민의 권리와 사업자의 책무. -/
abbrev participation (citizen policyParticipationRight informationRight : Prop) : Prop :=
  citizen → policyParticipationRight ∧ informationRight

/-- 제6조제1항. 식품안전관리기본계획 등 중 수치 기준 ‘5년마다’. -/
abbrev bound6p1 (years : Nat) : Prop := years = 5

/-- 제6조제3항. 식품안전관리기본계획 등 중 각 호의 결합(모두). -/
abbrev items6p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제4항. 식품안전관리기본계획 등 중 주기 ‘매년’. -/
def intervalYears6p4 : Nat := 1

/-- 제8조제1항. 위원회의 구성 등 중 수치 기준 ‘20명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop := people ≤ 20

/-- 제17조제1항. 검사명령 중 각 호의 결합(어느 하나). -/
abbrev items17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 위해성평가 중 각 호의 결합(어느 하나). -/
abbrev items20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의4제1항. 예측센터의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev items23s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조제2항. 소비자등의 참여 중 각 호의 결합(어느 하나). -/
abbrev items28p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제3항. 소비자등의 참여 중 수치 기준 ‘120일 이내’. -/
abbrev bound28p3 (days : Nat) : Prop := days ≤ 120

end KoreanLaw.FoodSafety
