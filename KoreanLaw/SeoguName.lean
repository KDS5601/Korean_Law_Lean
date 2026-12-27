import KoreanLaw.Core

/-! 인천광역시 서구 명칭 변경에 관한 법률 -/

namespace KoreanLaw.SeoguName

/-- 본문. 인천광역시 서구를 서해구로 변경. -/
abbrev rename (formerlyIncheonSeoGu nowSeohaeGu : Prop) : Prop :=
  formerlyIncheonSeoGu → nowSeohaeGu

end KoreanLaw.SeoguName
