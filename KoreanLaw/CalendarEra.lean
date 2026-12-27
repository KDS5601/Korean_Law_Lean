import KoreanLaw.Core

/-! 연호에 관한 법률 -/

namespace KoreanLaw.CalendarEra

/-- 본문. 대한민국 공용 연호는 서력기원. -/
abbrev officialEra (officialKoreanEra commonEra : Prop) : Prop :=
  officialKoreanEra ↔ commonEra

end KoreanLaw.CalendarEra
