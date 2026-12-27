import KoreanLaw.Core

/-! 한국법학원 육성법 -/

namespace KoreanLaw.LawInstitute

/-- 제6조. 한국법학원 이외의 자가 한국법학원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount7p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LawInstitute
