import KoreanLaw.Core

/-! 인천광역시 제물포구ㆍ영종구 및 검단구 설치 등에 관한 법률 -/

namespace KoreanLaw.IncheonDistricts

/-- 제2조제1항. 인천광역시 두 자치구의 폐지. -/
abbrev abolition (jungGuAbolished dongGuAbolished : Prop) : Prop :=
  jungGuAbolished ∧ dongGuAbolished

end KoreanLaw.IncheonDistricts
