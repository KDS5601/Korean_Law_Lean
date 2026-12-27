import KoreanLaw.Core

/-! 정부대표 및 특별사절의 임명과 권한에 관한 법률 -/

namespace KoreanLaw.SpecialEnvoys

/-- 제7조제1항. 정부대표 또는 특별사절의 복수 임명 시 서열 결정과 수석 지명. -/
abbrev delegation (ranked leadNamed : Prop) (appointed : Nat) : Prop :=
  appointed ≥ 2 → ranked ∧ leadNamed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 수석정부대표 등 중 ‘2명 이상’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 2

end KoreanLaw.SpecialEnvoys
