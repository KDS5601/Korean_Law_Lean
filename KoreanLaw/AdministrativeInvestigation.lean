import KoreanLaw.Core

/-! 행정조사기본법 -/

namespace KoreanLaw.AdministrativeInvestigation

/-- 제4조제1항·제2항. 최소 범위, 남용 금지 및 조사 대상 선정. -/
abbrev principles (minimum abuse suitableSelection : Prop) := minimum ∧ ¬ abuse ∧ suitableSelection

/-- 제5조. 법령등의 근거와 자발적인 협조 단서. -/
abbrev basis (authorized voluntary : Prop) := authorized ∨ voluntary

/-- 제9조제1항. 출석·진술 요구 시 출석요구서 발송. -/
abbrev summons (attendanceOrStatement sentWithListedMatters : Prop) :=
  attendanceOrStatement → sentWithListedMatters

/-- 제12조. 시료채취의 한도 및 손실 보상. -/
abbrev sample (minimal interferesWithNormalEconomicActivity : Prop) :=
  minimal ∧ ¬ interferesWithNormalEconomicActivity
abbrev compensation (lossFromSampling compensatedAsPrescribed : Prop) :=
  lossFromSampling → compensatedAsPrescribed

/-- 제15조제1항 본문. 중복조사 제한의 동일성 요건. -/
abbrev repetition (priorRegularOrOccasional sameSubject sameMatter : Prop) :=
  priorRegularOrOccasional ∧ sameSubject ∧ sameMatter

/-- 제17조제1항 본문. 조사 개시 전 통지 일수. -/
def noticeDays : Nat := 7

/-- 제18조. 조사를 받을 수 없을 때 연기 요청 사유와 신청서 기재 내용. -/
abbrev postponement (notified unable disaster prescribedReason : Prop) :=
  notified ∧ unable ∧ (disaster ∨ prescribedReason)
abbrev application (period reason : Prop) := period ∧ reason

/-- 제21조제2항. 제출 의견의 반영. -/
abbrev opinion (submitted reasonable reflected : Prop) := submitted ∧ reasonable → reflected

/-- 제23조제2항. 관계 전문가의 입회와 의견 진술. -/
abbrev expert (qualified mayAttend mayStateOpinion : Prop) :=
  qualified → mayAttend ∧ mayStateOpinion

/-- 제24조. 조사결과 확정 후 특별규정이 없을 때의 통지 기한. -/
abbrev resultNotice (specialRule : Prop) (days : Nat) := ¬ specialRule → days ≤ 7

end KoreanLaw.AdministrativeInvestigation
