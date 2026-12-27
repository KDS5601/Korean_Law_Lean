import KoreanLaw.Core

/-! 경상북도와 대구광역시 간 관할구역 변경에 관한 법률 -/

namespace KoreanLaw.Gunwi

/-- 본문. 군위군의 관할구역 변경 결과. -/
abbrev transfer (withinGyeongbuk withinDaegu : Prop) : Prop :=
  ¬withinGyeongbuk ∧ withinDaegu

end KoreanLaw.Gunwi
