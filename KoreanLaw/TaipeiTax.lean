import KoreanLaw.Core

/-! 주타이베이 대한민국 대표부와 주한국 타이베이 대표부 간의 소득에 관한 조세의 이중과세 방지와 탈세 예방을 위한 약정의 이행에 관한 법률 -/

namespace KoreanLaw.TaipeiTax

/-- 제2조. 양 대표부 간 이중과세 방지ㆍ탈세 예방 약정 이행. -/
abbrev implementation (taipeiIncomeTaxArrangement followsSchedule : Prop) : Prop :=
  taipeiIncomeTaxArrangement → followsSchedule

end KoreanLaw.TaipeiTax
