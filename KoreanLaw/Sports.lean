import KoreanLaw.Core

/-! 스포츠기본법 -/

namespace KoreanLaw.Sports

/-- 제4조. 국민의 권리. -/
abbrev sportsRight (citizen nondiscrimination freeParticipationRight enjoymentRight : Prop) : Prop :=
  citizen → nondiscrimination ∧ freeParticipationRight ∧ enjoymentRight

/-- 제5조제1항. 국가와 지방자치단체의 책무. -/
abbrev policy (state adopted implemented fundingEffort efficientManagementEffort : Prop) : Prop :=
  state → adopted ∧ implemented ∧ fundingEffort ∧ efficientManagementEffort

/-- 제8조제1항. 스포츠 진흥 기본계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound8p1 (years : Nat) : Prop := years = 5

/-- 제8조제2항. 스포츠 진흥 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items8p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제8조제4항. 스포츠 진흥 기본계획의 수립 등 중 주기 ‘매년’. -/
def intervalYears8p4 : Nat := 1

end KoreanLaw.Sports
