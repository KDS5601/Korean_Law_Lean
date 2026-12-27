import KoreanLaw.Core

/-! 귀속재산처리법 -/

namespace KoreanLaw.VestedProperty

/-- 제30조. 이사제를 실시할 수 있는 중요 기업체와 공동관리인 인원 한도. -/
abbrev jointManagement (importantEnterprise : Prop) (managers : Nat) : Prop :=
  importantEnterprise ∧ 1 ≤ managers ∧ managers ≤ 9

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조. 제12조 중 ‘1년이상’. -/
abbrev bound12 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조. 제22조 중 ‘2년이내’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조. 제22조 중 ‘4년이내’. -/
abbrev bound22n2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제30조. 제30조 중 ‘9인이내’. -/
abbrev bound30 (people : Nat) : Prop :=
  people ≤ 9

/-- 제40조. 제40조 중 ‘5년이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조. 제41조 중 ‘3년이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 3

end KoreanLaw.VestedProperty
