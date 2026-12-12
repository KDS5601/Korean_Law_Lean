import KoreanLaw.Core

/-! 해사안전기본법 -/

namespace KoreanLaw.MaritimeSafety

/-- 제4조제1항. 국가 등의 책무. -/
abbrev policy (state localGov safetyMeasuresAdopted implemented : Prop) : Prop :=
  (state ∨ localGov) → safetyMeasuresAdopted ∧ implemented

/-- 제5조제1항. 국민 등의 책무. -/
abbrev cooperation (citizen activePolicyCooperation : Prop) : Prop :=
  citizen → activePolicyCooperation

/-- 제7조제1항. 국가해사안전기본계획 중 수치 기준 ‘5년 단위’. -/
abbrev bound7p1_1 (years : Nat) : Prop := years = 5

/-- 제7조제1항. 국가해사안전기본계획 중 수치 기준 ‘10년 단위’. -/
abbrev bound7p1_2 (years : Nat) : Prop := years = 10

/-- 제8조제1항. 해사안전시행계획의 수립ㆍ시행 중 주기 ‘매년’. -/
def intervalYears8p1 : Nat := 1

/-- 제9조제1항. 해사안전실태조사 중 수치 기준 ‘5년마다’. -/
abbrev bound9p1 (years : Nat) : Prop := years = 5

/-- 제13조제4항. 해사안전관리 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev items13p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 국제해사기구의 국제협약 이행 기본계획 등 중 수치 기준 ‘7년마다’. -/
abbrev bound20p1 (years : Nat) : Prop := years = 7

/-- 제20조제2항. 국제해사기구의 국제협약 이행 기본계획 등 중 주기 ‘매년’. -/
def intervalYears20p2 : Nat := 1

/-- 제31조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound31_1 (years : Nat) : Prop := years ≤ 3

/-- 제31조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound31_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제33조제1항. 과태료 중 수치 기준 ‘300만원 이하’. -/
abbrev bound33p1 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items33p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제2항. 과태료 중 수치 기준 ‘200만원 이하’. -/
abbrev bound33p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 200

end KoreanLaw.MaritimeSafety
