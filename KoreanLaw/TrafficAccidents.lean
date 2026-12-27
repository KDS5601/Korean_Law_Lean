import KoreanLaw.Core

/-! 교통사고처리 특례법 -/

namespace KoreanLaw.TrafficAccidents

/-- 제4조제1항. 보험ㆍ공제 가입에 따른 공소제기 제한. 제3조제2항 단서, 중상해, 지급의무 소멸 예외. -/
abbrev prosecutionBar (coveredOffense insuredOrMutual articleThreeException seriousInjury
    paymentDutyLost : Prop) : Prop :=
  coveredOffense ∧ insuredOrMutual ∧
    ¬(articleThreeException ∨ seriousInjury ∨ paymentDutyLost)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 처벌의 특례 중 ‘5년 이하’. -/
abbrev bound3p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제3조제1항. 처벌의 특례 중 ‘2천만원 이하’(원 단위). -/
abbrev amount3p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제5조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제5조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount5p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제5조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound5p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제5조제3항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount5p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제6조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare6 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.TrafficAccidents
