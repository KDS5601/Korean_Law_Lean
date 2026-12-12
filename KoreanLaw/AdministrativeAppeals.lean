import KoreanLaw.Core

/-! 행정심판법 -/

namespace KoreanLaw.AdministrativeAppeals

/-- 제3조제2항. 대통령의 처분 또는 부작위에 관한 청구 제한. -/
abbrev presidentialBar (presidentialActOrOmission allowedByOtherLaw : Prop) :=
  presidentialActOrOmission ∧ ¬ allowedByOtherLaw

/-- 제5조. 행정심판의 종류. -/
inductive Appeal where
  | revocation | declarationOfNullityEtc | performanceOfDuty
  deriving Repr, DecidableEq

/-- 제7조제1항. 위원장 한 명을 포함한 위원 수. -/
abbrev committee (members chairs : Nat) := chairs = 1 ∧ chairs ≤ members ∧ members ≤ 50

/-- 제9조제2항. 중앙행정심판위원회 임명직 상임위원 임기와 연임. -/
abbrev standingMember (years renewals : Nat) := years = 3 ∧ renewals ≤ 1

/-- 제15조제1항. 공동 청구 시 선정대표자를 두는 경우의 인원. -/
abbrev representatives (count : Nat) := 1 ≤ count ∧ count ≤ 3

/-- 제24조제1항. 심판청구서 등을 받은 후 위원회 송부 기간의 기본 일수. -/
def forwardingDays : Nat := 10

/-- 제27조제1항. 처분이 있음을 알게 된 날부터의 일반 청구기간. -/
def filingDays : Nat := 90

/-- 제30조제1항. 심판청구 자체는 처분의 효력·집행·절차의 속행에 영향을 주지 않는다. -/
abbrev filingAlone (altersEffect altersExecution altersContinuation : Prop) :=
  ¬ altersEffect ∧ ¬ altersExecution ∧ ¬ altersContinuation

/-- 제42조제1항. 심판청구 취하의 시기와 서면 요건. -/
abbrev withdrawal (beforeResolution written : Prop) := beforeResolution ∧ written

/-- 제45조. 재결의 기본 기한과 부득이한 사정이 있는 경우 위원장의 직권 연장. -/
def decisionDays (extended : Bool) := if extended then 60 + 30 else 60
abbrev extensionNotice (extended : Prop) (daysBeforeEnd : Nat) := extended → 7 ≤ daysBeforeEnd

/-- 제47조. 심판대상 밖의 재결 및 청구인에게 불리한 변경 금지. -/
abbrev limits (outsideSubject worseForClaimant : Prop) := ¬ outsideSubject ∧ ¬ worseForClaimant

/-- 제48조제2항. 청구인에게 송달된 때 재결의 효력 발생. -/
abbrev effect (servedOnClaimant takesEffect : Prop) := servedOnClaimant → takesEffect

/-- 제51조. 이미 재결이 있는 경우의 재청구 제한. -/
abbrev repeatBar (decided sameDecision sameActOrOmission : Prop) :=
  decided ∧ (sameDecision ∨ sameActOrOmission)

end KoreanLaw.AdministrativeAppeals
