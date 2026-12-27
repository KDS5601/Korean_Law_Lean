import KoreanLaw.Core

/-! 부동산등기 특별조치법 -/

namespace KoreanLaw.SpecialRegistration

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 소유권이전등기등 신청의무 중 ‘60일 이내’. -/
abbrev bound2p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제2조제3항. 소유권이전등기등 신청의무 중 ‘60일 이내’. -/
abbrev bound2p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제2조제5항. 소유권이전등기등 신청의무 중 ‘60일 이내’. -/
abbrev bound2p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제8조. 벌칙 중 ‘3년 이하’. -/
abbrev bound8 (years : Nat) : Prop :=
  years ≤ 3

/-- 제8조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount8 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제9조. 벌칙 중 ‘1년 이하’. -/
abbrev bound9 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount9 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제10조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare10 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제11조제1항. 과태료 중 ‘5배 이하’. -/
abbrev bound11p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

end KoreanLaw.SpecialRegistration
