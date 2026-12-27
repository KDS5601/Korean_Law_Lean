import KoreanLaw.Core

/-! 인지 첩부·첨부 및 공탁 제공에 관한 특례법 -/

namespace KoreanLaw.CourtStampExceptions

/-- 제3조. 국가의 소송 수행 시 공탁 제외. -/
abbrev deposit (stateConductingSuit stateParty administrativeProceedings civilProcedureDeposit :
    Prop) : Prop :=
  stateConductingSuit ∧ (stateParty ∨ administrativeProceedings) → ¬civilProcedureDeposit

end KoreanLaw.CourtStampExceptions
