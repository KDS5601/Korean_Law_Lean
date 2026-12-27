import KoreanLaw.Core

/-! 민사소송 등 인지법 -/

namespace KoreanLaw.CivilFilingFees

/-- 제10조. 제2조부터 제9조까지에 규정되지 않은 신청서의 인지액과 면제 대상. -/
abbrev otherApplication (answer evidence promptCourt exemptByRule : Prop) (won : Nat) : Prop :=
  ((answer ∨ evidence ∨ promptCourt ∨ exemptByRule) ∧ won = 0) ∨
    (¬(answer ∨ evidence ∨ promptCourt ∨ exemptByRule) ∧ won = 500)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항제1호. 소장 중 ‘1천만원 미만’(원 단위). -/
abbrev amount2p1i1 (won : Nat) : Prop :=
  won < 10000000

/-- 제2조제1항제2호. 소장 중 ‘1천만원 이상’(원 단위). -/
abbrev amount2p1i2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제2조제1항제2호. 소장 중 ‘1억원 미만’(원 단위). -/
abbrev amount2p1i2n2 (won : Nat) : Prop :=
  won < 100000000

/-- 제2조제1항제3호. 소장 중 ‘1억원 이상’(원 단위). -/
abbrev amount2p1i3 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제2조제1항제3호. 소장 중 ‘10억원 미만’(원 단위). -/
abbrev amount2p1i3n2 (won : Nat) : Prop :=
  won < 1000000000

/-- 제2조제1항제4호. 소장 중 ‘10억원 이상’(원 단위). -/
abbrev amount2p1i4 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제2조제2항. 소장 중 ‘1천원 미만’(원 단위). -/
abbrev amount2p2 (won : Nat) : Prop :=
  won < 1000

/-- 제2조제2항. 소장 중 ‘100원 미만’(원 단위). -/
abbrev amount2p2n2 (won : Nat) : Prop :=
  won < 100

/-- 제13조제2항제1호. 인지를 붙이지 아니한 경우의 효력 중 ‘3천만원 이하’(원 단위). -/
abbrev amount13p2i1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제13조제2항제2호. 인지를 붙이지 아니한 경우의 효력 중 ‘3천만원 초과’(원 단위). -/
abbrev amount13p2i2 (won : Nat) : Prop :=
  won > 30000000

/-- 제13조제2항제2호. 인지를 붙이지 아니한 경우의 효력 중 ‘5억원 이하’(원 단위). -/
abbrev amount13p2i2n2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제14조제1항. 인지액 중 일정액의 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제14조제1항. 인지액 중 일정액의 환급 중 ‘10만원 미만’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won < 100000

/-- 제14조제2항. 인지액 중 일정액의 환급 중 ‘3년 이내’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≤ 3

end KoreanLaw.CivilFilingFees
