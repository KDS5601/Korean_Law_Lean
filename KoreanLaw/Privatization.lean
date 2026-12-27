import KoreanLaw.Core

/-! 공기업의 경영구조개선 및 민영화에 관한 법률 -/

namespace KoreanLaw.Privatization

/-- 제5조제4항. 비상임이사 연간 선임 수. 정수의 3분의 1이 정수인 경우. -/
abbrev outsideDirectors (seats appointed : Nat) : Prop :=
  0 < seats ∧ 3 * appointed = seats

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 이사 중 ‘100분의 50미만’. -/
abbrev ratio5p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제5조제4항. 이사 중 ‘매년’의 주기. -/
abbrev annual5p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 이사회 중 ‘4분의 1이상’. -/
abbrev ratio6p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제11조제3항. 사장추천위원회 중 ‘2분의 1이내’. -/
abbrev ratio11p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≤ 1 * base

/-- 제18조제1항. 동일인의 주식소유제한 중 ‘100분의 15이내’. -/
abbrev ratio18p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 15 * base

/-- 제21조제2항. 적용배제 중 ‘100분의 51 이상’. -/
abbrev ratio21p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 51 * base

end KoreanLaw.Privatization
