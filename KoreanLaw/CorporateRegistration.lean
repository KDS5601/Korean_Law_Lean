import KoreanLaw.Core

/-! 법인의 등기사항 등에 관한 특례법 -/

namespace KoreanLaw.CorporateRegistration

/-- 제2조. 법인 임원 등기 시 주민등록번호 기재와 대표권 없는 임원 주소 생략. -/
abbrev officerRegistration (registering idIncluded represents addressIncluded : Prop) : Prop :=
  (registering → idIncluded) ∧ (registering ∧ ¬represents → ¬addressIncluded)

end KoreanLaw.CorporateRegistration
