import KoreanLaw.Core

/-! 충청북도 청주시 설치 및 지원특례에 관한 법률 -/

namespace KoreanLaw.Cheongju

/-- 제4조제1항. 청주시장의 종전시군 상생발전방안 이행. -/
abbrev agreement (agreedByFormerHeads faithfullyImplementedByMayor : Prop) : Prop :=
  agreedByFormerHeads → faithfullyImplementedByMayor

end KoreanLaw.Cheongju
