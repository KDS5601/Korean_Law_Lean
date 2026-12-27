import KoreanLaw.Core

/-! 울산광역시설치등에관한법률 -/

namespace KoreanLaw.Ulsan

/-- 제3조. 종전 울산시 일원과 광역시 관할구역. -/
abbrev territory (inMetropolitanUlsan inFormerUlsanCity : Prop) : Prop :=
  inMetropolitanUlsan ↔ inFormerUlsanCity

end KoreanLaw.Ulsan
