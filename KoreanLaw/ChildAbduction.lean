import KoreanLaw.Core

/-! 헤이그 국제아동탈취협약 이행에 관한 법률 -/

namespace KoreanLaw.ChildAbduction

/-- 제5조제2항. 협약 제27조에 따라 신청 수리를 거절할 수 있는 사유. -/
abbrev mayDecline (requirementsMet clearlyUngrounded : Prop) : Prop :=
  ¬requirementsMet ∨ clearlyUngrounded

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항제1호. ‘아동’의 정의 중 ‘16세 미만’. -/
abbrev bound2p1i1 (age : Nat) : Prop :=
  age < 16

/-- 제7조제2항. 아동의 불법적인 이동 또는 유치 사실의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조. 관계 기관에 대한 협조요청 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제4항. 청구권자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제2항. 이행명령 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount13p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제13조제3항. 이행명령 등 중 ‘30일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조. 지연이유의 고지 중 ‘6주 이내’. -/
abbrev bound14 (weeks : Nat) : Prop :=
  weeks ≤ 6

end KoreanLaw.ChildAbduction
