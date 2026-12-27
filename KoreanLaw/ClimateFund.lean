import KoreanLaw.Core

/-! 녹색기후기금의 운영지원에 관한 법률 -/

namespace KoreanLaw.ClimateFund

/-- 제2조제2항. 기금 행위에 대한 국내 관계 법령 준수. -/
abbrev compliance (fundActsUnderFirstParagraph followsKoreanLaw : Prop) : Prop :=
  fundActsUnderFirstParagraph → followsKoreanLaw

end KoreanLaw.ClimateFund
