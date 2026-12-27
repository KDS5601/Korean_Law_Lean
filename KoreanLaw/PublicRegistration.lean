import KoreanLaw.Core

/-! 국ㆍ공유 부동산의 등기 촉탁에 관한 법률 -/

namespace KoreanLaw.PublicRegistration

/-- 제2조제2항. 지방자치단체 소유 부동산 등기 촉탁권자. -/
abbrev registration (ownedByLocalGovernment requestedByItsHead : Prop) : Prop :=
  ownedByLocalGovernment → requestedByItsHead

end KoreanLaw.PublicRegistration
