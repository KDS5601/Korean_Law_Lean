import KoreanLaw.Core

/-! 주거기본법 -/

namespace KoreanLaw.Housing

/-- 제4조. 다른 법률과의 관계. -/
abbrev legislation (state enactHousingLaw amendHousingLaw conforms : Prop) : Prop :=
  state ∧ (enactHousingLaw ∨ amendHousingLaw) → conforms

/-- 제5조제2항. 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound5p2_1 (years : Nat) : Prop := years = 10

/-- 제5조제2항. 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound5p2_2 (years : Nat) : Prop := years = 10

/-- 제5조제3항. 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound5p3_1 (years : Nat) : Prop := years = 10

/-- 제5조제3항. 주거종합계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound5p3_2 (years : Nat) : Prop := years = 5

/-- 제5조제6항. 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound5p6 (years : Nat) : Prop := years = 10

/-- 제6조제1항. 시ㆍ도 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound6p1_1 (years : Nat) : Prop := years = 10

/-- 제6조제1항. 시ㆍ도 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound6p1_2 (years : Nat) : Prop := years = 10

/-- 제6조제2항. 시ㆍ도 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound6p2 (years : Nat) : Prop := years = 10

/-- 제6조제3항. 시ㆍ도 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound6p3_1 (years : Nat) : Prop := years = 10

/-- 제6조제3항. 시ㆍ도 주거종합계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound6p3_2 (years : Nat) : Prop := years = 5

/-- 제6조제4항. 시ㆍ도 주거종합계획의 수립 중 수치 기준 ‘10년 단위’. -/
abbrev bound6p4 (years : Nat) : Prop := years = 10

/-- 제8조제2항. 주거정책심의위원회 중 수치 기준 ‘29명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop := people ≤ 29

/-- 제17조제5항. 최저주거기준의 설정 중 수치 기준 ‘5년마다’. -/
abbrev bound17p5 (years : Nat) : Prop := years = 5

/-- 제19조제4항. 유도주거기준의 설정 중 수치 기준 ‘5년마다’. -/
abbrev bound19p4 (years : Nat) : Prop := years = 5

/-- 제25조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound25_1 (years : Nat) : Prop := years ≤ 3

/-- 제25조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound25_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

end KoreanLaw.Housing
