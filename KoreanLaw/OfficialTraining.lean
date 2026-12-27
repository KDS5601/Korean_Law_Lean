import KoreanLaw.Core

/-! 공무원 인재개발법 -/

namespace KoreanLaw.OfficialTraining

/-- 제4조제3항. 전문교육훈련기관의 장이 소속 외의 사람을 교육훈련할 수 있는 경우. -/
abbrev outsideTraining (outsideAgency deemedNecessary : Prop) : Prop :=
  outsideAgency ∧ deemedNecessary

end KoreanLaw.OfficialTraining
