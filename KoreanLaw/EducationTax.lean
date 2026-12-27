import KoreanLaw.Core

/-! 교육세법 -/

namespace KoreanLaw.EducationTax

/-- 제5조제2항. 세율 조정 가능 범위. 기준 세율과 조정폭은 같은 단위다. -/
abbrev rateChange (educationFunding supplyNeeds byDecree : Prop) (base delta : Nat) : Prop :=
  0 < base ∧ (educationFunding ∨ supplyNeeds) ∧ byDecree ∧ 100 * delta ≤ 30 * base

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 납세의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의2제1항. 중간예납 중 ‘3개월 이하’. -/
abbrev bound8s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조의2제1항. 중간예납 중 ‘2개월 이내’. -/
abbrev bound8s2p1n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제10조제4항. 부과와 징수 중 ‘3개월 이하’. -/
abbrev bound10p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조제5항. 부과와 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.EducationTax
