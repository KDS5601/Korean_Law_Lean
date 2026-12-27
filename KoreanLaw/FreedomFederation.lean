import KoreanLaw.Core

/-! 한국자유총연맹 육성에 관한 법률 -/

namespace KoreanLaw.FreedomFederation

/-- 제6조제1항. 총연맹 이외의 자가 한국자유총연맹 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 사업계획서ㆍ결산 등 중 ‘2개월 이내’. -/
abbrev bound5p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제6조제2항. 유사명칭의 사용금지 중 ‘200만원 이하’(원 단위). -/
abbrev amount6p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.FreedomFederation
