import KoreanLaw.Core

/-! 한국학중앙연구원 육성법 -/

namespace KoreanLaw.KoreanStudies

/-- 제9조. 연구원 이외의 자가 한국학중앙연구원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 자료의 제공 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount11p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.KoreanStudies
