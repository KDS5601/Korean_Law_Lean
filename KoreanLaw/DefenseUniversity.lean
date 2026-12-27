import KoreanLaw.Core

/-! 국방대학교 설치법 -/

namespace KoreanLaw.DefenseUniversity

/-- 제8조제4항. 부총장 등 임기와 장성급 장교 예외. -/
abbrev tenure (coveredPost generalOfficer : Prop) (years : Nat) : Prop :=
  coveredPost ∧ ¬generalOfficer → years = 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제4항제1호. 교수등의 임용 등 중 ‘8년 이내’. -/
abbrev bound9p4i1 (years : Nat) : Prop :=
  years ≤ 8

/-- 제9조제4항제2호. 교수등의 임용 등 중 ‘6년 이내’. -/
abbrev bound9p4i2 (years : Nat) : Prop :=
  years ≤ 6

/-- 제9조제4항제3호. 교수등의 임용 등 중 ‘4년 이내’. -/
abbrev bound9p4i3 (years : Nat) : Prop :=
  years ≤ 4

end KoreanLaw.DefenseUniversity
