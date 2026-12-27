import KoreanLaw.Core

/-! 어업자원보호법 -/

namespace KoreanLaw.FishingProtection

/-- 제2조. 관할수역 어업의 허가 요건. -/
abbrev permit (intendedFishing inJurisdiction ministerialPermit : Prop) : Prop :=
  intendedFishing ∧ inJurisdiction → ministerialPermit

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 벌칙 중 ‘3년이하’. -/
abbrev bound3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제3조. 벌칙 중 ‘3천만원이하’(원 단위). -/
abbrev amount3 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.FishingProtection
