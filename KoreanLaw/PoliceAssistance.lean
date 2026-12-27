import KoreanLaw.Core

/-! 경찰직무 응원법 -/

namespace KoreanLaw.PoliceAssistance

/-- 제4조. 돌발사태 진압 또는 특수지구 경비를 위한 기동대 편성·파견 사유. -/
abbrev dispatch (incident specialArea particularlyNecessary : Prop) : Prop :=
  (incident ∨ specialArea) ∧ particularlyNecessary

end KoreanLaw.PoliceAssistance
