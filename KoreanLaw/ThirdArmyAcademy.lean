import KoreanLaw.Core

/-! 육군3사관학교 설치법 -/

namespace KoreanLaw.ThirdArmyAcademy

/-- 제2조. 육군3사관학교의 수업연한. -/
abbrev study (years : Nat) : Prop :=
  years = 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3호. 입학자격 중 ‘2년 이상’. -/
abbrev bound3i3 (years : Nat) : Prop :=
  years ≥ 2

end KoreanLaw.ThirdArmyAcademy
