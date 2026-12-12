import KoreanLaw.Core

/-! 경제안보를 위한 공급망 안정화 지원 기본법 -/

namespace KoreanLaw.SupplyChains

/-- 제4조제1항. 국가 및 지방자치단체의 책무. -/
abbrev protection (state localGov economicProtectionEffort : Prop) : Prop :=
  (state ∨ localGov) → economicProtectionEffort

/-- 제6조제1항. 다른 법률과의 관계. -/
abbrev applicability (economicSecurity supplyChain specialRule thisActApplies : Prop) : Prop :=
  (economicSecurity ∨ supplyChain) ∧ ¬ specialRule → thisActApplies

/-- 제7조제1항. 기본계획의 수립ㆍ시행 중 수치 기준 ‘3년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 3

/-- 제7조제4항. 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev items7p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제8조제1항. 시행계획의 수립ㆍ시행 등 중 주기 ‘매년’. -/
def intervalYears8p1 : Nat := 1

/-- 제10조제2항. 경제안보를 위한 공급망안정화위원회 중 수치 기준 ‘26명 이내’. -/
abbrev bound10p2 (people : Nat) : Prop := people ≤ 26

/-- 제15조제1항. 조기경보시스템 운영 중 각 호의 결합(어느 하나). -/
abbrev items15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 국가 등의 정보보호의무 중 수치 기준 ‘20일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop := days ≤ 20

/-- 제20조제1항. 공급망 안정화 선도사업자의 선정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev items20p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제4항. 경제안보품목등에 대한 지원 특례 중 각 호의 결합(어느 하나). -/
abbrev items27p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제1항. 위기품목의 지정 및 해제 중 각 호의 결합(어느 하나). -/
abbrev items29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제2항. 공급망안정화기금운용심의회의 설치 등 중 수치 기준 ‘7명 이내’. -/
abbrev bound43p2 (people : Nat) : Prop := people ≤ 7

/-- 제43조의2제1항. 연차보고 중 주기 ‘매년’. -/
def intervalYears43s2p1 : Nat := 1

/-- 제43조의2제2항. 연차보고 중 각 호의 결합(모두). -/
abbrev items43s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제46조제2항. 자료의 비공개 중 각 호의 결합(어느 하나). -/
abbrev items46p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조. 비밀준수의 의무 중 각 호의 결합(어느 하나). -/
abbrev items47 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev items48 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조제1항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound49p1_1 (years : Nat) : Prop := years ≤ 3

/-- 제49조제1항. 벌칙 중 수치 기준 ‘1억원 이하’. -/
abbrev bound49p1_2 (hundredMillionWon : Nat) : Prop := hundredMillionWon ≤ 1

/-- 제50조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound50_1 (years : Nat) : Prop := years ≤ 3

/-- 제50조. 벌칙 중 수치 기준 ‘1억원 이하’. -/
abbrev bound50_2 (hundredMillionWon : Nat) : Prop := hundredMillionWon ≤ 1

end KoreanLaw.SupplyChains
