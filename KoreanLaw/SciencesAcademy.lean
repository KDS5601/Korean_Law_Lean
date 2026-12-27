import KoreanLaw.Core

/-! 대한민국학술원법 -/

namespace KoreanLaw.SciencesAcademy

/-- 제12조제2항. 학술원 총회의 지위와 회장의 필요 인정 또는 회원 요구에 따른 소집. -/
abbrev assembly (highestAuthority necessary calledByPresident : Prop) (members requests : Nat) :
    Prop :=
  highestAuthority ∧ (necessary ∨ (members > 0 ∧ 3 * requests ≥ members) → calledByPresident)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 회원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제1호. 회원의 자격 중 ‘20년 이상’. -/
abbrev bound4i1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제4조제2호. 회원의 자격 중 ‘30년 이상’. -/
abbrev bound4i2 (years : Nat) : Prop :=
  years ≥ 30

/-- 제12조제2항. 회의 중 ‘3분의 1 이상’. -/
abbrev ratio12p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SciencesAcademy
