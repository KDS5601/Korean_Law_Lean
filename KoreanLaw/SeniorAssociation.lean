import KoreanLaw.Core

/-! 대한노인회 지원에 관한 법률 -/

namespace KoreanLaw.SeniorAssociation

/-- 제10조. 대한노인회 외의 자에 대한 동일·유사 명칭 사용 금지. -/
abbrev protectedName (association usesName similarName : Prop) : Prop :=
  ¬association → ¬usesName ∧ ¬similarName

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount11p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SeniorAssociation
