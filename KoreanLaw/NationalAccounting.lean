import KoreanLaw.Core

/-! 국가회계법 -/

namespace KoreanLaw.NationalAccounting

/-- 제3조. 적용 대상. -/
abbrev scope (generalAccount specialAccount statutoryFund : Prop) : Prop :=
  generalAccount ∨ specialAccount ∨ statutoryFund

/-- 제4조. 회계처리 원칙. -/
abbrev accounting (objectiveData evidence fairness sufficientInformation simple clear : Prop) : Prop :=
  objectiveData ∧ evidence ∧ fairness ∧ sufficientInformation ∧ simple ∧ clear

/-- 제5조. 회계연도 시작일과 종료일. -/
def fiscalStart : Nat × Nat := (1, 1)
def fiscalEnd : Nat × Nat := (12, 31)

/-- 제11조제1항. 회계처리 방식. -/
abbrev method (accrual doubleEntry : Prop) : Prop := accrual ∧ doubleEntry

/-- 제13조제1항. 연간 결산에 통합하는 범위. -/
abbrev consolidated (generalAccount specialAccounts funds : Prop) : Prop :=
  generalAccount ∧ specialAccounts ∧ funds

/-- 제13조제3항. 국가결산보고서의 작성·심의·승인. -/
abbrev stateReport (consolidation cabinetDeliberation presidentialApproval : Prop) : Prop :=
  consolidation ∧ cabinetDeliberation ∧ presidentialApproval

/-- 제14조. 결산보고서의 구성. -/
abbrev report (overview budgetAccounts financialStatements performance : Prop) : Prop :=
  overview ∧ budgetAccounts ∧ financialStatements ∧ performance

/-- 제14조. 재무제표의 구성. -/
abbrev statements (position operations netAssetsChange cashFlows : Prop) : Prop :=
  position ∧ operations ∧ netAssetsChange ∧ cashFlows

/-- 제24조제2항. 내부통제의 절차와 방법. -/
abbrev controls (procedures methods : Prop) : Prop := procedures ∧ methods

/-- 제25조. 회계장부의 비치와 관리. -/
abbrev books (maintained recorded managed : Prop) : Prop := maintained ∧ recorded ∧ managed

/-- 제26조제3항. 국가결산보고서에 필요한 자료 요구. -/
abbrev request (necessaryForStateReport relevantCentralAgency : Prop) : Prop :=
  necessaryForStateReport ∧ relevantCentralAgency

end KoreanLaw.NationalAccounting
