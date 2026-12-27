import KoreanLaw.Core

/-! 대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국 군대의 지위에 관한 협정의 시행에 관한 형사특별법 -/

namespace KoreanLaw.SofaCriminal

/-- 제3조. 미군법회의 요청에 대한 형사소송법 제152조부터 제155조 및 제177조 준용. -/
abbrev procedure (requestedByCourtMartial witnessSummons expertSummons compelledWitness
    articlesOneFiftyTwoThroughFive articleOneSeventySeven : Prop) : Prop :=
  requestedByCourtMartial ∧ (witnessSummons ∨ expertSummons ∨ compelledWitness) → articlesOneFiftyTwoThroughFive ∧ articleOneSeventySeven

end KoreanLaw.SofaCriminal
