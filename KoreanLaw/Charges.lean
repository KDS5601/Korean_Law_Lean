import KoreanLaw.Core

/-! 부담금관리 기본법 -/

namespace KoreanLaw.Charges

/-- 제3조. 부담금 설치의 제한. -/
abbrev statutoryBasis (chargeEstablished basedOnListedAct : Prop) : Prop :=
  chargeEstablished → basedOnListedAct

/-- 제5조제4항. 부담금 부과의 원칙 중 각 호의 결합(어느 하나). -/
abbrev items5p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의3제1항. 가산금 등. -/
abbrev surcharge (liable deadlineMissed mayAssessAndCollectUnderLaw : Prop) : Prop :=
  liable ∧ deadlineMissed → mayAssessAndCollectUnderLaw

/-- 제6조의2제1항. 부담금운용종합계획서의 국회제출 등 중 주기 ‘매년’. -/
def intervalYears6s2p1 : Nat := 1

/-- 제6조의2제2항. 부담금운용종합계획서의 국회제출 등 중 주기 ‘매년’. -/
def intervalYears6s2p2 : Nat := 1

/-- 제7조제1항. 부담금운용종합보고서의 국회제출 등 중 주기 ‘매년’. -/
def intervalYears7p1 : Nat := 1

/-- 제8조제1항. 부담금운용의 평가 중 수치 기준 ‘3년마다’. -/
abbrev bound8p1 (years : Nat) : Prop := years = 3

end KoreanLaw.Charges
