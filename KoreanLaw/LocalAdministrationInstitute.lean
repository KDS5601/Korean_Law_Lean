import KoreanLaw.Core

/-! 한국지방행정연구원 육성법 -/

namespace KoreanLaw.LocalAdministrationInstitute

/-- 제3조제1항. 연구원 운영의 재원 유형. -/
abbrev revenue (stateContribution localContribution otherIncome : Prop) : Prop :=
  stateContribution ∨ localContribution ∨ otherIncome

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조. 벌칙 중 ‘2년 이하’. -/
abbrev bound10 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount10 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.LocalAdministrationInstitute
