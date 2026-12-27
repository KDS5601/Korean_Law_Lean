import KoreanLaw.Core

/-! 비영리법인의 임원 처벌에 관한 법률 -/

namespace KoreanLaw.NonprofitOfficers

/-- 본문. 형사소추ㆍ형 집행 회피 목적 비영리법인 소멸의 선택형 상한. -/
abbrev evasion (coveredActor dissolvedNonprofit evadeProsecution evadeExecution prison fine : Prop)
    (years won : Nat) : Prop :=
  coveredActor ∧ dissolvedNonprofit ∧ (evadeProsecution ∨ evadeExecution) → (prison ∧ years ≤ 5) ∨ (fine ∧ won ≤ 50000000)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 본문. 본문 중 ‘5년 이하’. -/
abbrev bound0 (years : Nat) : Prop :=
  years ≤ 5

/-- 본문. 본문 중 ‘5천만원 이하’(원 단위). -/
abbrev amount0 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.NonprofitOfficers
