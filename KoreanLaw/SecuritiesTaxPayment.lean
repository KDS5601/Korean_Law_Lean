import KoreanLaw.Core

/-! 증권에 의한 세입납부에 관한 법률 -/

namespace KoreanLaw.SecuritiesTaxPayment

/-- 제3조제3항. 통지 발신 또는 공고 후 증권 반환청구 제한. -/
abbrev returnClaim (oneYearSinceDispatchOrAnnouncement mayClaimReturn : Prop) : Prop :=
  oneYearSinceDispatchOrAnnouncement → ¬mayClaimReturn

end KoreanLaw.SecuritiesTaxPayment
