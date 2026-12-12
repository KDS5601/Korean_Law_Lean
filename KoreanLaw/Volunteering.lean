import KoreanLaw.Core

/-! 자원봉사활동 기본법 -/

namespace KoreanLaw.Volunteering

/-- 제4조. 국가와 지방자치단체의 책무. -/
abbrev promotion (state localGov policyPrepared encouraged supported : Prop) : Prop :=
  (state ∨ localGov) → policyPrepared ∧ encouraged ∧ supported

/-- 제5조의2. 자원봉사활동의 강요 금지. -/
abbrev noCoercion (forcesIndividual forcesGroup : Prop) : Prop :=
  ¬ (forcesIndividual ∨ forcesGroup)

/-- 제9조제1항. 자원봉사활동의 진흥에 관한 국가기본계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound9p1 (years : Nat) : Prop := years = 5

/-- 제9조제2항. 자원봉사활동의 진흥에 관한 국가기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items9p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

end KoreanLaw.Volunteering
