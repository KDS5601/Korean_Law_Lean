import KoreanLaw.Core

/-! 산림기본법 -/

namespace KoreanLaw.Forestry

/-- 제5조제1항. 산림의 합리적 보전 및 이용. -/
abbrev balance (state localGov pursuingForestPolicyOrProject effortToBalanceConservationAndUse : Prop) : Prop :=
  (state ∨ localGov) ∧ pursuingForestPolicyOrProject → effortToBalanceConservationAndUse

/-- 제7조. 임업의 육성. -/
abbrev livelihoods (state localGov competitivenessEffort incomeImprovementEffort : Prop) : Prop :=
  (state ∨ localGov) → competitivenessEffort ∧ incomeImprovementEffort

/-- 제11조제3항. 산림기본계획의 수립ㆍ시행 중 수치 기준 ‘20년마다’. -/
abbrev bound11p3 (years : Nat) : Prop := years = 20

/-- 제12조. 산림과 임업동향에 관한 연차보고 중 주기 ‘매년’. -/
def intervalYears12 : Nat := 1

end KoreanLaw.Forestry
