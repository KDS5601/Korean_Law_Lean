import KoreanLaw.Core

/-! 청원법 -/

namespace KoreanLaw.Petition

/-- 제3조. 국회와 지방의회에 적용하지 않는 범위. -/
abbrev excludedForLegislatures (article paragraph : Nat) : Prop :=
  (8 ≤ article ∧ article ≤ 10) ∨ (article = 11 ∧ paragraph = 2) ∨
    (13 ≤ article ∧ article ≤ 15) ∨ (21 ≤ article ∧ article ≤ 23)

/-- 제5조. 청원사항. -/
inductive Subject where
  | redress | correctiveOrDisciplinaryAction | legislation
  | publicSystemsOrFacilities | otherWithinAuthority
  deriving Repr, DecidableEq

/-- 제6조. 청원 처리를 하지 않을 수 있는 사유 및 사유 통지. -/
abbrev processingException (officialSecret otherProceeding falseAccusation
    falseDefamationOfInstitution privateMatter unclearPetitionerOrContent : Prop) : Prop :=
  officialSecret ∨ otherProceeding ∨ falseAccusation ∨ falseDefamationOfInstitution ∨
    privateMatter ∨ unclearPetitionerOrContent
abbrev reasonsNotice (declined reasonsNotified : Prop) : Prop := declined → reasonsNotified

/-- 제7조제2항. 담당 부서와 인력. -/
abbrev staffing (responsibleDepartment adequateStaff : Prop) : Prop :=
  responsibleDepartment ∧ adequateStaff

/-- 제8조제1항. 청원심의회의 심의사항. -/
inductive Deliberation where
  | publication | processing | otherPetitionMatters
  deriving Repr, DecidableEq

/-- 제9조제1항·제2항. 청원서의 기재 및 서명 방식. -/
abbrev petitionForm (name address residence : Prop) (online : Bool)
    (signed electronicallyVerified : Prop) : Prop :=
  name ∧ (address ∨ residence) ∧ (if online then electronicallyVerified else signed)

/-- 제11조제2항. 공개청원으로 표시할 수 있는 청원사항. -/
def publicSubject : Subject → Bool
  | .legislation | .publicSystemsOrFacilities => true
  | _ => false

/-- 제11조제3항. 공동청원 대표자의 수와 표시. -/
abbrev representatives (count : Nat) (listed : Prop) : Prop :=
  1 ≤ count ∧ count ≤ 3 ∧ listed

/-- 제12조제1항. 제출된 청원서의 접수. -/
abbrev receipt (submittedUnderArticle11 acceptedWithoutDelay : Prop) : Prop :=
  submittedUnderArticle11 → acceptedWithoutDelay

/-- 제13조제1항·제2항. 공개 여부 결정 기한과 국민 의견 청취 기간. -/
abbrev publicationDecision (elapsedDays : Nat) (deliberated notified : Prop) : Prop :=
  elapsedDays ≤ 15 ∧ deliberated ∧ notified
def publicCommentDays : Nat := 30

/-- 제14조제1항. 접수 및 처리 상황의 통지·공개. -/
abbrev progress (notified publicPetition publishedOnline : Prop) : Prop :=
  notified ∧ (publicPetition → publishedOnline)

/-- 제15조제2항. 소관 기관에 대한 이송 및 청원인 통지. -/
abbrev transfer (otherAuthority transferredWithoutDelay notified : Prop) : Prop :=
  otherAuthority → transferredWithoutDelay ∧ notified

/-- 제16조제1항·제2항. 반복청원과 이중청원. -/
abbrev repeated (samePetitioner sameContent sameAuthority : Prop) (submissions : Nat) : Prop :=
  samePetitioner ∧ sameContent ∧ sameAuthority ∧ 2 ≤ submissions
abbrev duplicate (samePetitioner sameContent : Prop) (authorities : Nat) : Prop :=
  samePetitioner ∧ sameContent ∧ 2 ≤ authorities

/-- 제17조. 청원 취하 가능 시점. -/
abbrev mayWithdraw (processingEnded : Prop) : Prop := ¬ processingEnded

/-- 제18조. 별도 조사가 필요한 경우의 조사 의무. -/
abbrev investigation (received needsInvestigation withoutDelay diligent fair : Prop) : Prop :=
  received ∧ needsInvestigation → withoutDelay ∧ diligent ∧ fair

/-- 제21조제2항·제3항. 통상 처리기간 및 연장. -/
abbrev ordinaryPeriod (elapsed publicationDecisionDays commentDays : Nat) : Prop :=
  publicationDecisionDays + commentDays ≤ elapsed ∧
    elapsed - (publicationDecisionDays + commentDays) ≤ 90
abbrev mayExtend (unavoidable : Prop) (previousExtensions extraDays : Nat) : Prop :=
  unavoidable ∧ previousExtensions = 0 ∧ 0 < extraDays ∧ extraDays ≤ 60

/-- 제22조제1항·제2항. 이의신청과 결정. -/
abbrev objection (contestsNonpublication overdue written : Prop) (daysSinceTrigger : Nat) : Prop :=
  (contestsNonpublication ∨ overdue) ∧ written ∧ daysSinceTrigger ≤ 30
def objectionDecisionDays : Nat := 15

/-- 제25조. 모해 목적의 허위 사실 적시 금지. -/
abbrev prohibitedPetition (intentToHarm falseFacts : Prop) : Prop := intentToHarm ∧ falseFacts

/-- 제26조. 청원을 이유로 한 차별대우 및 불이익 강요 금지. -/
abbrev prohibitedTreatment (becauseOfPetition discrimination forcedDisadvantage : Prop) : Prop :=
  becauseOfPetition ∧ (discrimination ∨ forcedDisadvantage)

/-- 제27조. 제25조 위반에 대한 형의 종류별 상한. -/
inductive Penalty where
  | imprisonmentYears (years : Nat)
  | fineWon (won : Nat)
  deriving Repr, DecidableEq
def withinMaximum : Penalty → Prop
  | .imprisonmentYears n => n ≤ 5
  | .fineWon n => n ≤ 50000000

end KoreanLaw.Petition
