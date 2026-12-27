import KoreanLaw.Core

/-! 청원산림보호직원 배치에 관한 법률 -/

namespace KoreanLaw.ForestGuards

/-- 제9조제1항. 산림보호직원 경비 미납 시 배치 보류ㆍ중지 재량. -/
abbrev deployment (costsUnpaidAtDeadline mayWithholdOrSuspend : Prop) : Prop :=
  costsUnpaidAtDeadline → mayWithholdOrSuspend

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 청원산림보호직원의 배치 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제1항. 당연 퇴직 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항. 당연 퇴직 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.ForestGuards
