import KoreanLaw.Core

/-! 행정절차법 -/

namespace KoreanLaw.AdministrativeProcedure

/-- 제1조. 행정 참여를 통한 공정성·투명성·신뢰성 확보와 권익 보호. -/
abbrev purpose (participation fairness transparency trust protection : Prop) :=
  participation ∧ fairness ∧ transparency ∧ trust ∧ protection

/-- 제3조제1항·제2항. 열거된 행정절차에 관한 기본 적용 범위. -/
abbrev scope (listedProcedure specialLaw excluded : Prop) :=
  listedProcedure ∧ ¬ specialLaw ∧ ¬ excluded

/-- 제4조제1항. 행정청의 직무상 신의성실. -/
abbrev goodFaith (performingDuty actingInGoodFaith : Prop) := performingDuty → actingInGoodFaith

/-- 제5조. 명확성 및 해석 요청에 대한 응답. -/
abbrev clarity (specific clear : Prop) := specific ∧ clear
abbrev interpretation (unclear requested specialReason comply : Prop) :=
  unclear ∧ requested ∧ ¬ specialReason → comply

/-- 제11조제1항. 당사자등의 공동행위 시 대표자 선정. -/
abbrev representation (jointAction maySelect : Prop) := jointAction → maySelect

/-- 제15조제1항·제2항. 도달의 효력 및 전자문서 도달 의제. -/
abbrev service (specialRule reached effective : Prop) := ¬ specialRule ∧ reached → effective
abbrev electronic (servedElectronically enteredDesignatedSystem deemedReceived : Prop) :=
  servedElectronically ∧ enteredDesignatedSystem → deemedReceived

/-- 제19조제2항. 부득이한 사유로 처리기간 내 처리가 곤란한 경우의 연장 한도. -/
abbrev extension (unavoidableDifficulty : Prop) (priorExtensions original extra : Nat) :=
  unavoidableDifficulty ∧ priorExtensions = 0 ∧ extra ≤ original

/-- 제21조제1항. 사전 통지 대상이 되는 처분의 종류. -/
abbrev priorNoticeTarget (imposesObligation restrictsInterests : Prop) :=
  imposesObligation ∨ restrictsInterests

/-- 제25조. 명백한 잘못의 정정과 통지. -/
abbrev correction (typo miscalculation similarObviousError correctPromptly notify : Prop) :=
  (typo ∨ miscalculation ∨ similarObviousError) → correctPromptly ∧ notify

/-- 제38조. 공청회 개최 사전 통지 일수. -/
def hearingNoticeDays : Nat := 14

/-- 제43조. 특별한 사정이 없을 때 입법예고기간의 하한. -/
abbrev noticePeriod (specialCircumstances : Prop) (localRule : Bool) (days : Nat) :=
  ¬ specialCircumstances → (if localRule then 20 else 40) ≤ days

/-- 제48조. 최소한의 행정지도 및 부당한 강요와 불이익 금지. -/
abbrev guidance (minimum improperCoercion disadvantageForNoncompliance : Prop) :=
  minimum ∧ ¬ improperCoercion ∧ ¬ disadvantageForNoncompliance

end KoreanLaw.AdministrativeProcedure
