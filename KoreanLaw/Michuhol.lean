import KoreanLaw.Core

/-! 인천광역시 남구 명칭 변경에 관한 법률 -/

namespace KoreanLaw.Michuhol

/-- 본문. 인천광역시 남구를 미추홀구로 변경. -/
abbrev rename (formerlyIncheonNamGu nowMichuholGu : Prop) : Prop :=
  formerlyIncheonNamGu → nowMichuholGu

end KoreanLaw.Michuhol
