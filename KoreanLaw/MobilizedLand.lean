import KoreanLaw.Core

/-! 국가보위에 관한 특별조치법 제5조제4항에 의한 동원대상지역 내의 토지의 수용ㆍ사용에 관한 특별조치령에 의하여 수용ㆍ사용된 토지의 정리에 관한 특별조치법 -/

namespace KoreanLaw.MobilizedLand

/-- 제2조제3항. 통지 수령일 또는 최종 공고 종료일부터 환매권 제한. -/
abbrev repurchase (threeMonthsElapsed mayExercise : Prop) : Prop :=
  threeMonthsElapsed → ¬mayExercise

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 환매권이 소멸되지 아니한 수용토지의 처리 중 ‘5년 이내’. -/
abbrev bound2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제3조제1항. 환매권이 소멸된 수용토지의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제1항제1호. 환매권이 소멸된 수용토지의 처리 중 ‘5년 이내’. -/
abbrev bound3p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제3조제3항. 환매권이 소멸된 수용토지의 처리 중 ‘3개월 이내’. -/
abbrev bound3p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제4조제4항. 수용토지의 수의계약에 따른 매각 중 ‘6개월 이내’. -/
abbrev bound4p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조제2항. 무상 사용 중인 국ㆍ공유토지의 처리 중 ‘3개월 이내’. -/
abbrev bound5p2 (months : Nat) : Prop :=
  months ≤ 3

end KoreanLaw.MobilizedLand
