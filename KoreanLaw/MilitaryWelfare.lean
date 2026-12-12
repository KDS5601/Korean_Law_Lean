import KoreanLaw.Core

/-! 군인복지기본법 -/

namespace KoreanLaw.MilitaryWelfare

/-- 제3조제1항. 국가의 책무. -/
abbrev conditions (state conditionsForService conditionsForStableLifeAfterDischarge : Prop) : Prop :=
  state → conditionsForService ∧ conditionsForStableLifeAfterDischarge

/-- 제4조. 다른 법률과의 관계. -/
abbrev applicability (militaryWelfareMatter otherLawGoverns thisActApplies : Prop) : Prop :=
  militaryWelfareMatter ∧ ¬ otherLawGoverns → thisActApplies

/-- 제6조제1항. 군인복지기본계획의 수립ㆍ시행 중 수치 기준 ‘5년마다’. -/
abbrev bound6p1 (years : Nat) : Prop := years = 5

/-- 제6조제2항. 군인복지기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev items6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제7조제1항. 실태조사 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제8조제2항. 군인복지위원회 중 수치 기준 ‘10인 이내’. -/
abbrev bound8p2 (people : Nat) : Prop := people ≤ 10

/-- 제9조제1항. 군 숙소 지원 등 중 각 호의 결합(어느 하나). -/
abbrev items9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제1항. 군 숙소 관리 업무의 위탁 중 각 호의 결합(어느 하나). -/
abbrev items9s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제2항. 군 숙소 관리 업무의 위탁 중 각 호의 결합(어느 하나). -/
abbrev items9s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 주택의 우선공급 등 중 수치 기준 ‘10년 이상’. -/
abbrev bound10p1 (years : Nat) : Prop := 10 ≤ years

/-- 제11조제3항. 보육 및 교육 지원 중 각 호의 결합(어느 하나). -/
abbrev items11p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.MilitaryWelfare
