import KoreanLaw.Core

/-! 대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국 군대의 지위에 관한 협정의 시행에 관한 민사특별법 -/

namespace KoreanLaw.SofaCivil

/-- 제5조제2항. 소송 지원의 방법과 절차 위임. -/
abbrev delegation (supportMethodsByDecree proceduresByDecree : Prop) : Prop :=
  supportMethodsByDecree ∧ proceduresByDecree

end KoreanLaw.SofaCivil
