import KoreanLaw.Core

/-! 국가에 귀속하는 상속재산 이전에 관한 법률 -/

namespace KoreanLaw.Escheat

/-- 제2조. 외국 주소지의 상속재산 관리 이전. -/
abbrev managementTransfer (covered foreignDomicile immediate toConsul toActingConsul : Prop) : Prop
    :=
  covered ∧ foreignDomicile → immediate ∧ (toConsul ∨ toActingConsul)

end KoreanLaw.Escheat
