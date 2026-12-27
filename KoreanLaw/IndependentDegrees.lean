import KoreanLaw.Core

/-! 독학에 의한 학위취득에 관한 법률 -/

namespace KoreanLaw.IndependentDegrees

/-- 제2조. 독학자의 학위취득 편의 제공. -/
abbrev degree (selfLearnerSeekingDegree stateProvidesNecessaryFacilities : Prop) : Prop :=
  selfLearnerSeekingDegree → stateProvidesNecessaryFacilities

end KoreanLaw.IndependentDegrees
