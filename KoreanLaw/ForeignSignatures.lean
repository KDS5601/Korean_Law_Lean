import KoreanLaw.Core

/-! 외국인의 서명날인에 관한 법률 -/

namespace KoreanLaw.ForeignSignatures

/-- 본문. 외국인 서명 대체와 본국 서명날인 제도 예외. -/
abbrev signature (foreigner signatureAndSealRequired sealOnlyRequired homeCountryUsesSealSystem
    signatureAloneAllowed : Prop) : Prop :=
  foreigner ∧ (signatureAndSealRequired ∨ sealOnlyRequired) ∧ ¬homeCountryUsesSealSystem → signatureAloneAllowed

end KoreanLaw.ForeignSignatures
