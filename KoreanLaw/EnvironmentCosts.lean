import KoreanLaw.Core

/-! 환경개선비용 부담법 -/

namespace KoreanLaw.EnvironmentCosts

/-- 제20조제1항. 첫 문장에 따른 개선부담금 독촉기간 하한. -/
abbrev demand (unpaidWhenDue reminderIssued : Prop) (days : Nat) : Prop :=
  unpaidWhenDue → reminderIssued ∧ 10 ≤ days

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제3항. 환경개선부담금의 부과ㆍ징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item8 item9 : Prop) : Prop :=
  item1 ∨ item8 ∨ item9

/-- 제20조제1항. 강제징수 등 중 ‘10일 이상’. -/
abbrev bound20p1 (days : Nat) : Prop :=
  days ≥ 10

/-- 제21조제1항. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.EnvironmentCosts
