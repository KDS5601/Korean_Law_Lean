import KoreanLaw.Core

/-! 인구전략기본법 -/

namespace KoreanLaw.Population

/-- 제4조제1항. 국가 및 지방자치단체의 책무. -/
abbrev policy (state nationalPolicyAdopted nationalPolicyImplemented localGov fitsNationalPolicy fitsLocalConditions localPolicyAdopted localPolicyImplemented : Prop) : Prop :=
  (state → nationalPolicyAdopted ∧ nationalPolicyImplemented) ∧ (localGov → fitsNationalPolicy ∧ fitsLocalConditions ∧ localPolicyAdopted ∧ localPolicyImplemented)

/-- 제32조제1항. 인구전략 기본계획 중 수치 기준 ‘5년마다’. -/
abbrev bound32p1 (years : Nat) : Prop := years = 5

/-- 제32조제3항. 인구전략 기본계획 중 각 호의 결합(모두). -/
abbrev items32p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제33조제3항. 연도별 시행계획 등 중 주기 ‘매년’. -/
def intervalYears33p3 : Nat := 1

/-- 제33조제4항. 연도별 시행계획 등 중 주기 ‘매년’. -/
def intervalYears33p4 : Nat := 1

/-- 제36조제3항. 인구전략위원회 중 수치 기준 ‘40명 이내’. -/
abbrev bound36p3 (people : Nat) : Prop := people ≤ 40

/-- 제41조제1항. 인구정책에 대한 조사ㆍ분석ㆍ평가 중 주기 ‘매년’. -/
def intervalYears41p1 : Nat := 1

/-- 제42조제4항. 전문기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev items42p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.Population
