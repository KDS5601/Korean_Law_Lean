import KoreanLaw.Core

/-! 한국보건의료인국가시험원법 -/

namespace KoreanLaw.HealthExams

/-- 제18조제2항. 국시원의 시험과목·방법·합격자 결정방법 변경 계획 사전 공지. -/
abbrev examChange (change announced : Prop) (leadYears : Nat) : Prop :=
  change → announced ∧ leadYears ≥ 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제8조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 시험계획 승인 등 중 ‘2년 이상’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제25조. 벌칙 중 ‘2년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.HealthExams
