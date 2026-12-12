import KoreanLaw.Core

/-! 질서위반행위규제법 -/

namespace KoreanLaw.PublicOrder

/-- 제6조. 질서위반행위 법정주의. -/
abbrev legality (imposeFine statutoryBasis : Prop) := imposeFine → statutoryBasis

/-- 제7조. 고의 또는 과실이 없는 때의 과태료 배제. -/
abbrev lackOfFault (intent negligence fine : Prop) := ¬ (intent ∨ negligence) → ¬ fine

/-- 제8조. 위법성의 착오에 정당한 이유가 있는 경우. -/
abbrev mistake (believedLawful justified : Prop) := believedLawful ∧ justified

/-- 제9조. 다른 법률의 특별규정을 유보한 책임연령. -/
abbrev ageExemption (age : Nat) (specialRule : Prop) := age < 14 ∧ ¬ specialRule

/-- 제10조제1항. 심신장애로 인한 판단·행위 능력의 결여. -/
abbrev incapacity (lossOfJudgmentDueToDisorder lossOfControlDueToDisorder : Prop) :=
  lossOfJudgmentDueToDisorder ∨ lossOfControlDueToDisorder

/-- 제12조제1항. 다수인의 가담 시 각자의 행위 의제. -/
abbrev participation (participants : Nat) (eachDeemedActor : Prop) := 2 ≤ participants → eachDeemedActor

/-- 제13조제1항. 한 행위가 여러 질서위반행위에 해당할 때 가장 중한 과태료. -/
def highestFine (first second : Nat) (others : List Nat) : Nat :=
  others.foldl max (max first second)

/-- 제16조제1항. 의견 제출 기회의 최저 기간. -/
abbrev opportunity (days : Nat) := 10 ≤ days

/-- 제20조. 부과 통지를 받은 날부터 서면 이의제기 및 처분의 효력 상실. -/
abbrev objection (days : Nat) (written filedWithAgency : Prop) :=
  days ≤ 60 ∧ written ∧ filedWithAgency
abbrev effect (properObjection remainsEffective : Prop) := properObjection → ¬ remainsEffective

/-- 제21조제1항 본문. 법원 통보 기한의 일수. -/
def notificationDays : Nat := 14

end KoreanLaw.PublicOrder
