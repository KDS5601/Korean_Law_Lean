import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 형법 총칙. 불처벌·감경 사유의 해당 여부와 최종 처벌 여부를 구별한다. -/

namespace KoreanLaw.Criminal

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제91조. 정의 선언. -/
def «정의».«국헌을 문란할 목적» : LegalTerm .criminal :=
  ⟨"국헌을 문란할 목적", "제91조", "본장에서 국헌을 문란할 목적이라 함은 다음 각호의 1에 해당함을 말한다.\n1. 헌법 또는 법률에 정한 절차에 의하지 아니하고 헌법 또는 법률의 기능을 소멸시키는 것\n2. 헌법에 의하여 설치된 국가기관을 강압에 의하여 전복 또는 그 권능행사를 불가능하게 하는 것"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제1조제1항·제2항. 행위 시 범죄였던 행위에 대하여 확정 전 한 번의 법률 변경을 비교한다. -/
def governingLaw : Change → ApplicableLaw
  | .abolished | .lighter => .later
  | .unchanged | .heavier => .atAct

/-- 제1조제3항. 확정 후 비범죄화만으로 집행 면제 요건을 판단한다. -/
abbrev executionExempt (postFinalChange : Change) := postFinalChange = .abolished

/-- 제2조. 대한민국 영역 내의 내국인·외국인 범죄. -/
abbrev domesticOffence (domestic national foreigner : Prop) := domestic ∧ (national ∨ foreigner)

/-- 제3조. 내국인의 국외범. -/
abbrev nationalAbroad (abroad national : Prop) := abroad ∧ national

/-- 제4조. 국외 대한민국 선박·항공기 안의 외국인 범죄. -/
abbrev onKoreanCraft (abroad foreigner koreanShip koreanAircraft : Prop) :=
  abroad ∧ foreigner ∧ (koreanShip ∨ koreanAircraft)

/-- 제6조. 제5조의 죄를 제외한 외국인의 국외범. -/
abbrev protectiveGround (foreignOffenderAbroad againstKoreaOrNational listedInFive
    offenceLocally prosecutionExemptLocally executionExemptLocally : Prop) :=
  foreignOffenderAbroad ∧ againstKoreaOrNational ∧ ¬ listedInFive ∧
  offenceLocally ∧ ¬ prosecutionExemptLocally ∧ ¬ executionExemptLocally

/-- 제8조. 다른 법령의 죄에 대한 형법 총칙의 보충 적용. -/
abbrev generalPartApplies (otherStatuteOffence specialRule : Prop) :=
  otherStatuteOffence ∧ ¬ specialRule

/-- 제9조. 행위 당시 만 나이에 관한 불처벌 사유. -/
abbrev tooYoung (ageAtAct : Nat) := ageAtAct < 14

inductive Capacity where
  | absent | diminished | full
  deriving DecidableEq, Repr

inductive MentalEffect where
  | notPunished | mitigationPermitted | noReliefUnderArticle10
  deriving DecidableEq, Repr

/-- 제10조. 심신장애로 변별능력 또는 의사결정능력이 없으면 absent로 입력한다.
위험 발생을 예견하고 자의로 야기한 경우에만 제3항이 우선한다. -/
def mentalEffect (capacity : Capacity) (foresawRisk selfInduced : Bool) : MentalEffect :=
  if foresawRisk && selfInduced then .noReliefUnderArticle10
  else match capacity with
    | .absent => .notPunished
    | .diminished => .mitigationPermitted
    | .full => .noReliefUnderArticle10

/-- 제11조. 듣기와 말하기 양쪽의 장애가 있을 때의 필요적 감경. -/
abbrev requiredReduction (hearing speech : Prop) := hearing ∧ speech

/-- 제12조. 저항할 수 없는 폭력 또는 법문에서 정한 방어 불가능한 협박에 의한 강요. -/
abbrev compulsionGround (forcedByIrresistibleViolence forcedByUnavoidableThreat : Prop) :=
  forcedByIrresistibleViolence ∨ forcedByUnavoidableThreat

/-- 제13조. 구성요건 사실의 인식이 없는 경우의 불처벌 사유. -/
abbrev lackOfIntentGround (aware specialRule : Prop) := ¬ aware ∧ ¬ specialRule

/-- 제14조. 과실 처벌의 필요조건. 다른 구성요건은 별도 판단한다. -/
abbrev negligenceTest (neglectedCareCausedUnawareness specialRule : Prop) :=
  neglectedCareCausedUnawareness ∧ specialRule

/-- 제16조. 법률의 착오에 정당한 이유가 있어야 한다. -/
abbrev legalMistakeGround (believedNotOffence justified : Prop) := believedNotOffence ∧ justified

/-- 제20조. 법령에 의한 행위, 업무로 인한 행위, 그 밖에 사회상규에 위배되지 않는 행위. -/
abbrev justifiedAct (byLaw inBusiness consistentWithSocialNorms : Prop) :=
  byLaw ∨ inBusiness ∨ consistentWithSocialNorms

/-- 제25조제1항. 실행의 착수 및 미완료·결과 불발생. -/
abbrev attemptTest (started completed resultOccurred : Prop) :=
  started ∧ (¬ completed ∨ ¬ resultOccurred)

/-- 제26조. 자의에 의한 중지 또는 결과 방지의 필요적 감면 사유. -/
abbrev voluntaryDesistance (started voluntarilyStopped voluntarilyPreventedResult : Prop) :=
  started ∧ (voluntarilyStopped ∨ voluntarilyPreventedResult)

/-- 제28조. 특별 규정 없이 실행 착수 전인 예비·음모의 불처벌 사유. -/
abbrev preparationGround (preparationOrConspiracy started specialRule : Prop) :=
  preparationOrConspiracy ∧ ¬ started ∧ ¬ specialRule

/-- 제29조. 미수범을 처벌할 죄는 각칙에서 정한다. -/
abbrev attemptPunishment (punishedAsAttempt specialPartProvides : Prop) :=
  punishedAsAttempt → specialPartProvides

end KoreanLaw.Criminal
