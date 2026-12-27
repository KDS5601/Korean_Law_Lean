import KoreanLaw.Core

/-! 국회사무처법 -/

namespace KoreanLaw.AssemblySecretariat

/-- 제3조제1항. 사무총장 외에 두는 차장의 정수. -/
abbrev deputies (count : Nat) : Prop :=
  count = 2

end KoreanLaw.AssemblySecretariat
