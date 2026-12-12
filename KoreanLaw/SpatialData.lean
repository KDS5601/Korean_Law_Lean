import KoreanLaw.Core

/-! 국가공간정보 기본법 -/

namespace KoreanLaw.SpatialData

/-- 제3조의2. 공간정보 취득ㆍ관리의 기본원칙 중 각 호의 결합(어느 하나). -/
abbrev items3s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조. 다른 법률과의 관계. -/
abbrev applicability (spatialDataMatter specialRule thisActApplies : Prop) : Prop :=
  spatialDataMatter ∧ ¬ specialRule → thisActApplies

/-- 제5조제1항. 국가공간정보위원회. -/
abbrev committee (establishedAtTransportMinistry deliberates coordinates : Prop) : Prop :=
  establishedAtTransportMinistry ∧ deliberates ∧ coordinates

/-- 제5조제3항. 국가공간정보위원회 중 수치 기준 ‘30인 이내’. -/
abbrev bound5p3 (people : Nat) : Prop := people ≤ 30

/-- 제6조제1항. 국가공간정보정책 기본계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound6p1 (years : Nat) : Prop := years = 5

/-- 제6조제2항. 국가공간정보정책 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제1항. 국가공간정보정책 시행계획 중 주기 ‘매년’. -/
def intervalYears7p1 : Nat := 1

/-- 제7조제2항. 국가공간정보정책 시행계획 중 주기 ‘매년’. -/
def intervalYears7p2 : Nat := 1

/-- 제8조제2항. 관리기관과의 협의 등 중 수치 기준 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop := days ≤ 30

/-- 제10조. 정부의 지원 중 각 호의 결합(어느 하나). -/
abbrev items10 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조제1항. 국가공간정보정책에 관한 연차보고 중 주기 ‘매년’. -/
def intervalYears11p1 : Nat := 1

/-- 제11조제2항. 국가공간정보정책에 관한 연차보고 중 각 호의 결합(모두). -/
abbrev items11p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제34조제2항. 공간정보의 복제 및 판매 등 중 각 호의 결합(어느 하나). -/
abbrev items34p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조의2제2항. 보안심사 중 수치 기준 ‘1년 이내’. -/
abbrev bound35s2p2 (years : Nat) : Prop := years ≤ 1

/-- 제35조의4제1항. 보안심사 전문기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev items35s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조의4제1항. 보안심사 전문기관의 지정취소 등 중 수치 기준 ‘6개월 이내’. -/
abbrev bound35s4p1 (months : Nat) : Prop := months ≤ 6

/-- 제38조의3. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev items38s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound39_1 (years : Nat) : Prop := years ≤ 2

/-- 제39조. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound39_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items40 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound40_1 (years : Nat) : Prop := years ≤ 1

/-- 제40조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound40_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

end KoreanLaw.SpatialData
