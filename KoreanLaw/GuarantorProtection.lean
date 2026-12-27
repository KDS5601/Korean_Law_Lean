import KoreanLaw.Core

/-! 보증인 보호를 위한 특별법 -/

namespace KoreanLaw.GuarantorProtection

/-- 제5조제1항. 미이행 또는 이행기 이행불능을 미리 안 경우의 통지 사유. 제2항의 금융기관 특례 포함. -/
abbrev noticeDue (monthsUnpaid : Nat) (financialCreditor inabilityKnownInAdvance : Prop) : Prop :=
  3 ≤ monthsUnpaid ∨ inabilityKnownInAdvance ∨ (financialCreditor ∧ 1 ≤ monthsUnpaid)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 채권자의 통지의무 등 중 ‘3개월 이상’. -/
abbrev bound5p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제5조제2항. 채권자의 통지의무 등 중 ‘1개월 이상’. -/
abbrev bound5p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제8조제4항. 금융기관 보증계약의 특칙 중 ‘7일 이내’. -/
abbrev bound8p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제8조제4항. 금융기관 보증계약의 특칙 중 ‘1개월 이내’. -/
abbrev bound8p4n2 (months : Nat) : Prop :=
  months ≤ 1

end KoreanLaw.GuarantorProtection
