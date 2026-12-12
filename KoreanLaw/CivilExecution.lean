import KoreanLaw.Core

/-! 민사집행법 -/

namespace KoreanLaw.CivilExecution

/-- 제1조. 민사집행의 범위. -/
inductive Enforcement where
  | compulsory | auctionToRealizeSecurity | statutoryAuction
  deriving Repr, DecidableEq

/-- 제2조. 집행실시자. -/
abbrev officer (specialRule byEnforcementOfficer : Prop) := ¬ specialRule → byEnforcementOfficer

/-- 제4조. 집행신청의 서면 요건. -/
abbrev application (applied written : Prop) := applied → written

/-- 제8조. 공휴일 및 야간의 집행에 관한 허가와 허가명령 제시. -/
abbrev specialTime (holiday night courtPermission orderShown : Prop) :=
  (holiday ∨ night) → courtPermission ∧ orderShown

/-- 제15조제1항·제2항. 즉시항고의 특별규정 및 고지일부터의 불변기간. -/
abbrev interlocutory (specialRule filedInOriginalCourt : Prop) (weeks : Nat) :=
  specialRule ∧ filedInOriginalCourt ∧ weeks ≤ 1

/-- 제17조제2항. 제1항의 결정은 확정이 효력 발생의 필요조건이다. -/
abbrev cancellation (effective finalDecision : Prop) := effective → finalDecision

/-- 제18조제1항. 채권자의 집행비용 예납. -/
abbrev expenses (creditorApplies expensesAdvanced : Prop) := creditorApplies → expensesAdvanced

/-- 제21조. 이 법이 정한 재판적의 전속성. -/
abbrev venue (specifiedHere exclusive : Prop) := specifiedHere → exclusive

/-- 제23조제1항. 민사집행 및 보전처분 절차에 관한 민사소송법 준용. -/
abbrev procedure (execution preservation specialRule useCivilProcedure : Prop) :=
  (execution ∨ preservation) ∧ ¬ specialRule → useCivilProcedure

/-- 제24조. 강제집행의 기초가 되는 종국판결의 요건. -/
abbrev judgment (terminalJudgment final provisionalEnforcement : Prop) :=
  terminalJudgment ∧ (final ∨ provisionalEnforcement)

/-- 제28조제1항. 집행력 있는 정본. -/
abbrev enforceableCopy (authenticatedCopy executionClause : Prop) :=
  authenticatedCopy ∧ executionClause

end KoreanLaw.CivilExecution
