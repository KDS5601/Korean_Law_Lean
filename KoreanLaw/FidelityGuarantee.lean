import KoreanLaw.Core

/-! 신원보증법 -/

namespace KoreanLaw.FidelityGuarantee

/-- 제3조제1항ㆍ제2항. 최초 신원보증계약의 유효기간(개월). 미약정이면 2년, 초과하면 2년으로 단축한다. -/
def termMonths (agreed : Option Nat) : Nat :=
  min (agreed.getD 24) 24

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 사용자의 통지의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조. 신원보증인의 계약해지권 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제2항. 신원보증인의 책임 중 ‘2명 이상’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≥ 2

end KoreanLaw.FidelityGuarantee
