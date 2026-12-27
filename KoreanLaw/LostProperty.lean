import KoreanLaw.Core

/-! 유실물법 -/

namespace KoreanLaw.LostProperty

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 보상금 중 ‘100분의 5 이상’. -/
abbrev ratio4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제4조. 보상금 중 ‘100분의 20 이하’. -/
abbrev ratio4n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제9조. 습득자의 권리 상실 중 ‘7일 이내’. -/
abbrev bound9 (days : Nat) : Prop :=
  days ≤ 7

/-- 제13조제3항. 매장물 중 ‘6개월 이내’. -/
abbrev bound13p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조. 수취하지 아니한 물건의 소유권 상실 중 ‘3개월 이내’. -/
abbrev bound14 (months : Nat) : Prop :=
  months ≤ 3

end KoreanLaw.LostProperty
