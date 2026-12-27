import KoreanLaw.Core

/-! 세계무역기구협정의 이행에 관한 특별법 -/

namespace KoreanLaw.WorldTrade

/-- 제13조. 구조조정사업 시행과 협정 발효 후 연례 국회 보고. -/
abbrev restructuring (implemented agreementInForce toAssembly : Prop) (reports : Nat) : Prop :=
  implemented ∧ (agreementInForce → reports = 1 ∧ toAssembly)

end KoreanLaw.WorldTrade
