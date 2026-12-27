import KoreanLaw.Core

/-! 하천편입토지 보상 등에 관한 특별조치법 -/

namespace KoreanLaw.RiverLandCompensation

/-- 제9조제1항. 시도지사의 보상금 지급·공탁 당일 등기신청 및 다른 권리 동시 소멸. -/
abbrev registration (compensated deposited appliedWithoutDelaySameDay otherRightsExtinguished :
    Prop) : Prop :=
  compensated ∨ deposited → appliedWithoutDelaySameDay ∧ otherRightsExtinguished

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 적용대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조. 통지 중 ‘매년’의 주기. -/
abbrev annual5 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 보상금의 공탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.RiverLandCompensation
