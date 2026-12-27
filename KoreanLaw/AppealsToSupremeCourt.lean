import KoreanLaw.Core

/-! 상고심절차에 관한 특례법 -/

namespace KoreanLaw.AppealsToSupremeCourt

/-- 제6조제2항. 상고기록 접수 후 4개월 내 판결 원본을 교부하지 않은 경우의 적용 배제. -/
abbrev exclusion (deliveredInTime applyFour applyFive : Prop) : Prop :=
  ¬deliveredInTime → ¬applyFour ∧ ¬applyFive

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 심리의 불속행 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조제3항. 심리의 불속행 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제2항. 특례의 제한 중 ‘4개월 이내’. -/
abbrev bound6p2 (months : Nat) : Prop :=
  months ≤ 4

end KoreanLaw.AppealsToSupremeCourt
