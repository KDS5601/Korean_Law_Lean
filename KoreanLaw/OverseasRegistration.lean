import KoreanLaw.Core

/-! 재외국민등록법 -/

namespace KoreanLaw.OverseasRegistration

/-- 제9조제3항. 통보받은 구주소지 등록공관장의 등록부 이송요청서 접수 후 이송. -/
abbrev registryTransfer (notified transferred : Prop) (daysFromRequest : Nat) : Prop :=
  notified → transferred ∧ daysFromRequest ≤ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 등록 기간 중 ‘90일 이내’. -/
abbrev bound4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제8조. 변경신고 중 ‘30일 이내’. -/
abbrev bound8 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제1항. 이동신고 중 ‘90일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제9조제3항. 이동신고 중 ‘7일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제9조의2. 귀국신고 중 ‘90일 이내’. -/
abbrev bound9s2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제9조의3. 등록말소 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.OverseasRegistration
