import KoreanLaw.Core

/-! 소액사건심판법 -/

namespace KoreanLaw.SmallClaims

/-- 제5조의6제1항. 부득이한 사유가 없어진 날 당시 외국 체류 여부에 따른 이의신청 추후보완 기간. -/
abbrev lateObjection (unavoidable : Prop) (abroadAtEnd : Bool) (elapsedDays : Nat) : Prop :=
  unavoidable ∧ elapsedDays ≤ (if abroadAtEnd then 30 else 14)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 상고 및 재항고 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의6제1항. 이의신청의 추후보완 중 ‘30일 이내’. -/
abbrev bound5s6p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조의7제1항. 이행권고결정의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의8제2항. 이행권고결정에 따른 강제집행의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.SmallClaims
