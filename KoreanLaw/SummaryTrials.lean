import KoreanLaw.Core

/-! 즉결심판에 관한 절차법 -/

namespace KoreanLaw.SummaryTrials

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 즉결심판의 대상 중 ‘20만원 이하’(원 단위). -/
abbrev amount2 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제11조제1항. 즉결심판의 선고 중 ‘7일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제11조제4항. 즉결심판의 선고 중 ‘7일 이내’. -/
abbrev bound11p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제14조제1항. 정식재판의 청구 중 ‘7일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제14조제2항. 정식재판의 청구 중 ‘7일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제14조제3항. 정식재판의 청구 중 ‘7일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 7

end KoreanLaw.SummaryTrials
