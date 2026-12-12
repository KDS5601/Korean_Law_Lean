import KoreanLaw.Core

/-! 국가유산기본법 -/

namespace KoreanLaw.Heritage

/-- 제4조제1항. 국가와 지방자치단체의 책무. -/
abbrev heritagePolicy (state comprehensive adopted implemented : Prop) : Prop :=
  state → comprehensive ∧ adopted ∧ implemented

/-- 제5조제1항. 국민의 권리와 의무. -/
abbrev enjoyment (citizen freeEnjoymentRight nondiscriminationRight : Prop) : Prop :=
  citizen → freeEnjoymentRight ∧ nondiscriminationRight

/-- 제9조의2제1항. 국가유산위원회의 구성 및 운영 중 수치 기준 ‘140명 이내’. -/
abbrev bound9s2p1 (people : Nat) : Prop := people ≤ 140

/-- 제9조의3제2항. 시ㆍ도유산위원회의 설치 중 각 호의 결합(모두). -/
abbrev items9s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제35조제1항. 과태료 중 수치 기준 ‘400만원 이하’. -/
abbrev bound35p1 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 400

end KoreanLaw.Heritage
