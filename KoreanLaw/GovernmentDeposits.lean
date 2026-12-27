import KoreanLaw.Core

/-! 정부보관금에 관한 법률 -/

namespace KoreanLaw.GovernmentDeposits

/-- 제4조. 보관금 수수 증서 인지 제외. -/
abbrev stamp (custodyMoneyReceiptOrPaymentCertificate stampAttached : Prop) : Prop :=
  custodyMoneyReceiptOrPaymentCertificate → ¬stampAttached

end KoreanLaw.GovernmentDeposits
