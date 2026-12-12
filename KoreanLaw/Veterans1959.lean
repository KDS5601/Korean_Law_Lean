import KoreanLaw.Core

/-! 1959년 12월 31일 이전에 퇴직한 군인의 퇴직급여금지급에 관한 특별법 -/

namespace KoreanLaw.Veterans1959

/-- 제2조제1호. 퇴직의 범위. -/
abbrev retirement (release retirementFromService removal : Prop) :=
  release ∨ retirementFromService ∨ removal

/-- 제2조제3호. 민법상 재산상속인인 유족의 범위. -/
abbrev survivor (heir spouseIncludingDeFacto child parent grandchild : Prop) :=
  heir ∧ (spouseIncludingDeFacto ∨ child ∨ parent ∨ grandchild)

/-- 제3조. 해당 기간 현역복무, 퇴직 당시 계급, 연금·일시금 및 단서의 합산 수급.
복무 개월 수는 1948년 8월 15일 이후부터 1959년 12월 31일 사이만 센다. -/
abbrev scope (serviceMonths : Nat) (rankQualified retiredByCutoff noPensionOrLumpSum
    retireeOrSurvivor alreadyCreditedAndPaid : Prop) :=
  24 ≤ serviceMonths ∧ rankQualified ∧ retiredByCutoff ∧ noPensionOrLumpSum ∧
  retireeOrSurvivor ∧ ¬ alreadyCreditedAndPaid

/-- 제4조제2항. 위원장을 포함한 위원 수. -/
abbrev committee (total chairs : Nat) := chairs = 1 ∧ chairs ≤ total ∧ total ≤ 9

/-- 제5조제1항. 1960년 시행 공무원연금법 준용과 예산 한도. -/
abbrev amount (calculatedByReferencedLaw : Prop) (payment budget : Nat) :=
  calculatedByReferencedLaw ∧ payment ≤ budget

/-- 제6조. 서면 신청과 법정 신청 마감일(연·월·일). -/
abbrev application (written evidenceAttached toCommittee : Prop) :=
  written ∧ evidenceAttached ∧ toCommittee
def deadline : Nat × Nat × Nat := (2028, 6, 30)

/-- 제7조. 신청 접수일부터 지급 여부와 금액의 결정 기한. -/
abbrev decision (days : Nat) (entitlementAndAmountDetermined : Prop) :=
  days ≤ 90 ∧ entitlementAndAmountDetermined

/-- 제8조제1항. 결정일부터 결정서 정본 송달 기한. -/
def serviceDays : Nat := 30

/-- 제9조제1항. 송달일부터 재심의 신청 기한. -/
abbrev review (objects : Prop) (daysSinceService : Nat) := objects ∧ daysSinceService ≤ 30

/-- 제10조제1항. 지급 청구 시 동의서 첨부와 지체 없는 청구. -/
abbrev claim (consentAttached withoutDelay : Prop) := consentAttached ∧ withoutDelay

/-- 제11조. 지급받을 권리의 양도·담보 제공·압류 금지. -/
abbrev rightProtection (assigned pledged attached : Prop) := ¬ (assigned ∨ pledged ∨ attached)

/-- 제12조. 종전 규정에 의하여 이 법 시행 전에 받은 전역급여금 공제. -/
abbrev deduction (gross earlierPayment net : Nat) := net + earlierPayment = gross

/-- 제13조제1항. 부정 수급 또는 잘못 지급한 경우의 환수. -/
abbrev recovery (paid improperMeans mistaken : Prop) := paid ∧ (improperMeans ∨ mistaken)

/-- 제14조제1항. 필요하다고 인정하는 경우 진술 청취. -/
abbrev statements (necessary mayHearRelatedPersonOrWitness : Prop) :=
  necessary → mayHearRelatedPersonOrWitness

/-- 제15조. 결정서 정본 송달일부터 행사하지 않은 기간에 관한 요건. -/
abbrev limitation (unusedYearsAfterService : Nat) := 3 ≤ unusedYearsAfterService

/-- 제16조제1호. 국가보안법 위반으로 금고 1년 이상의 실형이 확정된 경우. -/
abbrev exclusionOne (nationalSecurityActViolation actualConfinementOrMore finalSentence : Prop)
    (years : Nat) :=
  nationalSecurityActViolation ∧ actualConfinementOrMore ∧ 1 ≤ years ∧ finalSentence

/-- 제17조. 부정 수급의 징역 또는 벌금 상한 및 미수 처벌. -/
def imprisonmentMaxYears : Nat := 3
def fineMaxWon : Nat := 10000000
abbrev attempt (attemptedFraudulentReceipt punishable : Prop) := attemptedFraudulentReceipt → punishable

end KoreanLaw.Veterans1959
