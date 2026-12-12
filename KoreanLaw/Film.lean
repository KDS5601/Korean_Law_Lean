import KoreanLaw.Core

/-! 영상진흥기본법 -/

namespace KoreanLaw.Film

/-- 제3조. 다른 법률과의 관계. -/
abbrev applicability (filmPromotionMatter specialRule thisActApplies : Prop) : Prop :=
  filmPromotionMatter ∧ ¬ specialRule → thisActApplies

/-- 제4조. 창작의 자유 보장 등. -/
abbrev creativeFreedom (state freedomGuaranteed autonomyRespected : Prop) : Prop :=
  state → freedomGuaranteed ∧ autonomyRespected

end KoreanLaw.Film
