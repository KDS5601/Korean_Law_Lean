import KoreanLaw.Core

/-! 대한민국예술원법 -/

namespace KoreanLaw.ArtsAcademy

/-- 제11조제2항. 예술원 총회의 지위와 회장의 필요 인정 또는 회원 요구에 따른 소집. -/
abbrev assembly (highestAuthority necessary calledByPresident : Prop) (members requests : Nat) :
    Prop :=
  highestAuthority ∧ (necessary ∨ (members > 0 ∧ 3 * requests ≥ members) → calledByPresident)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 회원의 자격 중 ‘30년 이상’. -/
abbrev bound4 (years : Nat) : Prop :=
  years ≥ 30

/-- 제11조제2항. 회의 중 ‘3분의 1 이상’. -/
abbrev ratio11p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

end KoreanLaw.ArtsAcademy
