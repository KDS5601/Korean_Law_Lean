import KoreanLaw.Core

/-! 건강검진기본법 -/

namespace KoreanLaw.HealthScreening

/-- 제6조. 공공과 민간의 협력. -/
abbrev cooperation (healthWorker publicProvider privateProvider cooperationEffort : Prop) : Prop :=
  (healthWorker ∨ publicProvider ∨ privateProvider) → cooperationEffort

/-- 제7조제1항. 다른 법률과의 관계. -/
abbrev applicability (nationalScreening otherLawGoverns thisActApplies : Prop) : Prop :=
  nationalScreening ∧ ¬ otherLawGoverns → thisActApplies

/-- 제9조제1항. 위원회의 구성 중 수치 기준 ‘15인 이내’. -/
abbrev bound9p1 (people : Nat) : Prop := people ≤ 15

/-- 제11조제1항. 건강검진종합계획 중 수치 기준 ‘5년마다’. -/
abbrev bound11p1 (years : Nat) : Prop := years = 5

/-- 제11조제2항. 건강검진종합계획 중 각 호의 결합(모두). -/
abbrev items11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제16조제1항. 검진기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev items16p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제1항. 검진기관의 지정취소 등 중 수치 기준 ‘6개월 이내’. -/
abbrev bound16p1 (months : Nat) : Prop := months ≤ 6

/-- 제16조제2항. 검진기관의 지정취소 등 중 수치 기준 ‘2년 이내’. -/
abbrev bound16p2 (years : Nat) : Prop := years ≤ 2

/-- 제28조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound28_1 (years : Nat) : Prop := years ≤ 3

/-- 제28조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound28_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

end KoreanLaw.HealthScreening
