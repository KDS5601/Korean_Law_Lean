import KoreanLaw.Core

/-! 실화책임에 관한 법률 -/

namespace KoreanLaw.AccidentalFire

/-- 제2조. 실화로 인한 연소 부분 손해배상청구로 적용 한정. -/
abbrev application (applies negligentFire spreadDamage compensationClaim : Prop) : Prop :=
  applies → negligentFire ∧ spreadDamage ∧ compensationClaim

end KoreanLaw.AccidentalFire
