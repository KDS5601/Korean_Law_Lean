import KoreanLaw.Core

/-! 영유아특별회계법 -/

namespace KoreanLaw.EarlyEducationAccount

/-- 제5조제2항. 교육세 세입 예산액에서 고등·평생교육지원특별회계법 제6조제1항 금액을 뺀 잔액의 전입금 비율. 원 미만 처리 전 등식. -/
abbrev transfer (educationTax excluded transferWon : Nat) : Prop :=
  excluded ≤ educationTax ∧ 100 * transferWon = 60 * (educationTax - excluded)

end KoreanLaw.EarlyEducationAccount
