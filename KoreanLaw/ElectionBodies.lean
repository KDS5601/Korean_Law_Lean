import KoreanLaw.Core

/-! 세계선거기관협의회 지원에 관한 법률 -/

namespace KoreanLaw.ElectionBodies

/-- 제10조제1항. 협의회의 분담금 등 투명한 집행. -/
abbrev transparency (financialSupport transparentExecution : Prop) : Prop :=
  financialSupport → transparentExecution

end KoreanLaw.ElectionBodies
