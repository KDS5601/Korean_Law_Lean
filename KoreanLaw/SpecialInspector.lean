import KoreanLaw.Core

/-! 특별감찰관법 -/

namespace KoreanLaw.SpecialInspector

/-- 제6조제2항. 제5조의 사람에 대한 비위 정보의 신빙성ㆍ구체성과 신분관계 발생 후 행위 요건. -/
abbrev inspectionTrigger (credible specificallyIdentified afterStatusBegan : Prop) : Prop :=
  credible ∧ specificallyIdentified ∧ afterStatusBegan

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 비위행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제3항. 감찰개시 중 ‘1개월 이내’. -/
abbrev bound6p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제6조제4항. 감찰개시 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 특별감찰관의 임명 중 ‘15년 이상’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제7조제2항. 특별감찰관의 임명 중 ‘3일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제8조제2항. 특별감찰관의 임기 중 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조. 특별감찰관보와 감찰담당관 중 ‘10명 이내’. -/
abbrev bound9 (people : Nat) : Prop :=
  people ≤ 10

/-- 제10조제1항. 공무원 파견요청 등 중 ‘20명 이내’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제13조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 해임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p3n2 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.SpecialInspector
