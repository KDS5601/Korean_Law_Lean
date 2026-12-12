import KoreanLaw.Core

/-! 12ㆍ29여객기참사 피해구제 및 지원 등을 위한 특별법 -/

namespace KoreanLaw.FlightDecember29

/-- 제2조제1호. 사고 발생일과 편명. -/
def date : Nat × Nat × Nat := (2024, 12, 29)
def flightNumber : Nat := 2216

/-- 제2조제2호. 참사 당시 해당 여객기에 탑승한 사람 중 사망한 사람. -/
abbrev deceasedVictim (onBoard died : Prop) := onBoard ∧ died

/-- 제2조제3호. 배우자는 사실상 배우자를 포함한다. -/
abbrev relative (spouseOrDeFactoSpouse directAncestorOrDescendant sibling : Prop) :=
  spouseOrDeFactoSpouse ∨ directAncestorOrDescendant ∨ sibling
abbrev affected (survivingOccupant relativeOfDeceased relativeOfSurvivor : Prop) :=
  survivingOccupant ∨ relativeOfDeceased ∨ relativeOfSurvivor

/-- 제5조제1항. 열거한 방법으로 공연히 한 명예훼손 또는 모욕. -/
abbrev secondaryHarm (listedMethod publicly defamation insult : Prop) :=
  listedMethod ∧ publicly ∧ (defamation ∨ insult)

/-- 제6조. 법문에 명시된 우선 적용 범위. -/
abbrev priority (reliefOrSupportRelatedToDisaster thisActHasPriority : Prop) :=
  reliefOrSupportRelatedToDisaster → thisActHasPriority

/-- 제7조제1항. 피해 회복 지원 대책의 세 범위. -/
abbrev recovery (physical psychological economic : Prop) := physical ∧ psychological ∧ economic

/-- 제10조제1항. 생활지원금등의 구분. -/
inductive Support where
  | living | medical
  deriving Repr, DecidableEq

/-- 제11조제1항. 특별지원금을 지급할 수 있는 희생자의 연령 요건. -/
abbrev specialSupport (deceased : Prop) (age : Nat) := deceased ∧ age < 15

/-- 제14조제1항. 시행 후 치유휴직 신청기간(년). -/
def applicationYears (exceptionByDecree : Bool) := if exceptionByDecree then 3 else 1

/-- 제14조제2항. 치유휴직 기간과 별도의 연장 기간(개월). -/
abbrev leaveDuration (initial extra : Nat) (extensionByDecree : Prop) :=
  initial ≤ 6 ∧ (extra = 0 ∨ (extensionByDecree ∧ extra ≤ 6))

/-- 제14조제3항. 사업 계속이 불가능한 경우의 단서를 둔 해고·불이익 금지. -/
abbrev leaveProtection (businessCanContinue adverseBecauseOfLeave dismissalDuringLeave : Prop) :=
  businessCanContinue → ¬ adverseBecauseOfLeave ∧ ¬ dismissalDuringLeave

/-- 제23조제2항. 유가족단체 의견 청취와 자문위원 위촉. -/
abbrev advisoryGroup (members : Nat) (familiesHeard appointedByChair : Prop) :=
  members ≤ 20 ∧ familiesHeard ∧ appointedByChair

/-- 제25조제3항·제4항. 지원ㆍ추모위원회의 두 위원장과 정원. -/
abbrev committee (total chairs : Nat) (primeMinister designatedCivilian : Prop) :=
  chairs = 2 ∧ chairs ≤ total ∧ total ≤ 20 ∧ primeMinister ∧ designatedCivilian

/-- 제38조제1항. 부정 수급 또는 다른 사람이 부정 수급하게 한 경우의 상한. -/
def imprisonmentMaxYears : Nat := 5
def fineMaxWon : Nat := 50000000

end KoreanLaw.FlightDecember29
