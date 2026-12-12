import KoreanLaw.Core

/-! 청년기본법 -/

namespace KoreanLaw.YoungAdults

/-- 제3조제1호. 청년의 기본 연령 범위와 다른 법령ㆍ조례의 기준을 따를 수 있는 경우. -/
abbrev ageRule (age : Nat) (differentRule meetsOtherRule : Prop) : Prop :=
  (19 ≤ age ∧ age ≤ 34) ∨ (differentRule ∧ meetsOtherRule)

/-- 제4조제1항. 국가와 지방자치단체의 책무. -/
abbrev measures (state localGov legalMeasures institutionalMeasures implemented : Prop) : Prop :=
  (state ∨ localGov) → legalMeasures ∧ institutionalMeasures ∧ implemented

/-- 제8조제1항. 청년정책 기본계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound8p1 (years : Nat) : Prop := years = 5

/-- 제8조제2항. 청년정책 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items8p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제9조제1항. 연도별 시행계획의 수립ㆍ시행 등 중 주기 ‘매년’. -/
def intervalYears9p1 : Nat := 1

/-- 제9조제2항. 연도별 시행계획의 수립ㆍ시행 등 중 주기 ‘매년’. -/
def intervalYears9p2 : Nat := 1

/-- 제13조제3항. 청년정책조정위원회 중 수치 기준 ‘40명 이내’. -/
abbrev bound13p3 (people : Nat) : Prop := people ≤ 40

/-- 제24조의4제4항. 청년지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev items24s4p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 국회 보고 중 주기 ‘매년’. -/
def intervalYears27p2 : Nat := 1

end KoreanLaw.YoungAdults
