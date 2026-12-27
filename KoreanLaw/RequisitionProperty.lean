import KoreanLaw.Core

/-! 징발재산 정리에 관한 특별조치법 -/

namespace KoreanLaw.RequisitionProperty

/-- 제18조. 사유 징발재산 해제기한. 연월일 여덟 자리 기준. -/
abbrev release (privateRequisition purchasedUnderAct released : Prop) (date : Nat) : Prop :=
  privateRequisition ∧ ¬purchasedUnderAct → released ∧ date ≤ 19731231

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 매수통지 중 ‘3회 이상’. -/
abbrev bound4p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제5조. 매매 중 ‘30일 이내’. -/
abbrev bound5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제4항. 징발보상에 관한 특례 중 ‘3회 이상’. -/
abbrev bound8p4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제20조제1항. 환매권 중 ‘5년 이내’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제20조제2항. 환매권 중 ‘2회 이상’. -/
abbrev bound20p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제20조의2제3항. 매수한 징발재산의 처리 중 ‘2회 이상’. -/
abbrev bound20s2p3 (times : Nat) : Prop :=
  times ≥ 2

end KoreanLaw.RequisitionProperty
