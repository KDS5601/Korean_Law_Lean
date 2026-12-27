import KoreanLaw.Core

/-! 기간제 및 단시간근로자 보호 등에 관한 법률 -/

namespace KoreanLaw.FixedTermWork

/-- 제4조제1항. 반복 갱신을 합산한 총 계속근로기간이 2년을 넘는지와 단서 사유. -/
abbrev permitted (exceedsTwoYears exceptionApplies : Prop) : Prop :=
  ¬exceedsTwoYears ∨ exceptionApplies

/-- 제4조제2항. 단서 사유가 없거나 소멸한 경우 기간의 정함이 없는 근로계약으로 간주. -/
abbrev indefinite (exceedsTwoYears exceptionAbsent exceptionEnded : Prop) : Prop :=
  exceedsTwoYears ∧ (exceptionAbsent ∨ exceptionEnded)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용범위 중 ‘5인 이상’. -/
abbrev bound3p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제3조제2항. 적용범위 중 ‘4인 이하’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≤ 4

/-- 제6조제3항. 단시간근로자의 초과근로 제한 중 ‘100분의 50 이상’. -/
abbrev ratio6p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제11조제2항. 조정ㆍ중재 중 ‘14일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제4항. 조정ㆍ중재 중 ‘60일 이내’. -/
abbrev bound11p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제14조제1항. 시정명령 등의 확정 중 ‘10일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조제2항. 시정명령 등의 확정 중 ‘15일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제16조. 불리한 처우의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조. 벌칙 중 ‘2년 이하’. -/
abbrev bound21 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제22조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare23 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제24조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제24조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.FixedTermWork
