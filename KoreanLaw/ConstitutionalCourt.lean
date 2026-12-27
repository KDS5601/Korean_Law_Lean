import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 헌법재판소법 -/

namespace KoreanLaw.ConstitutionalCourt

/-- 제2조. 헌법재판소의 관장사항. -/
inductive CaseKind where
  | constitutionalReview | impeachment | partyDissolution | competenceDispute | complaint
  deriving Repr, DecidableEq

/-- 제3조. 재판관 정수. -/
def justices : Nat := 9

/-- 제5조제1항. 각 호의 경력을 합산한 재직기간과 연령 요건. -/
abbrev qualifications (age combinedCareerYears : Nat) : Prop :=
  40 ≤ age ∧ 15 ≤ combinedCareerYears

/-- 제5조제2항. 재판관 임명 결격사유. -/
abbrev disqualified (barredFromService imprisonmentOrHigher dismissedWithinFiveYears
    partyMember leftPartyWithinThreeYears candidateWithinFiveYears
    presidentialAdviserWithinThreeYears : Prop) : Prop :=
  barredFromService ∨ imprisonmentOrHigher ∨ dismissedWithinFiveYears ∨ partyMember ∨
    leftPartyWithinThreeYears ∨ candidateWithinFiveYears ∨ presidentialAdviserWithinThreeYears

/-- 제6조제1항·제2항. 대통령이 임명하는 재판관 중 국회 선출과 대법원장 지명 인원 및 청문. -/
abbrev appointments (assemblyElected chiefJusticeNominated : Nat) (hearingsHeld : Prop) : Prop :=
  assemblyElected = 3 ∧ chiefJusticeNominated = 3 ∧ hearingsHeld

/-- 제6조제4항. 임기 중 결원 시 후임자 임명 기한. -/
def vacancyDays : Nat := 30

/-- 제7조. 임기와 연임 및 정년. -/
def termYears : Nat := 6
def renewable : Bool := true
def retirementAge : Nat := 70

/-- 제8조. 의사에 반하는 해임의 제한. -/
abbrev protection (impeachmentDecision imprisonmentOrHigher : Prop) : Prop :=
  ¬ (impeachmentDecision ∨ imprisonmentOrHigher)

/-- 제9조. 정당 가입 및 정치 관여 금지. -/
abbrev politicalNeutrality (joinedParty politicalInvolvement : Prop) : Prop :=
  ¬ joinedParty ∧ ¬ politicalInvolvement

/-- 제16조제2항. 재판관회의 의결 정족수. -/
abbrev conference (v : Vote) : Prop :=
  v.valid ∧ 2 * v.total < 3 * v.present ∧ majority v.yes v.present

/-- 제22조제1항. 특별한 규정이 없을 때 재판부의 구성. -/
abbrev fullBench (specialProvision : Prop) (members allJustices : Nat) : Prop :=
  ¬ specialProvision → members = allJustices

/-- 제23조제1항. 심리에 필요한 출석 수. -/
abbrev hearing (present : Nat) : Prop := 7 ≤ present

/-- 제23조제2항. 종국심리 관여 재판관의 결정 정족수. -/
inductive Decision where
  | ordinary | unconstitutional | impeachment | dissolveParty | grantComplaint | changePrecedent
  deriving Repr, DecidableEq
abbrev decisionVotes (kind : Decision) (participating yes : Nat) : Prop :=
  yes ≤ participating ∧
    (match kind with
     | .ordinary => majority yes participating
     | _ => 6 ≤ yes)

/-- 제30조제1항·제2항. 심리의 방식. -/
inductive HearingMode where
  | oral | written
  deriving Repr, DecidableEq
def defaultMode : CaseKind → HearingMode
  | .constitutionalReview | .complaint => .written
  | .impeachment | .partyDissolution | .competenceDispute => .oral

/-- 제38조. 궐위로 7명 출석이 불가능한 기간을 뺀 심판기간. -/
abbrev withinDecisionPeriod (elapsed excludedVacancyDays : Nat) : Prop :=
  excludedVacancyDays ≤ elapsed ∧ elapsed - excludedVacancyDays ≤ 180

/-- 제39조. 동일한 사건에 대한 재심판 금지. -/
abbrev repeatBarred (sameCase alreadyAdjudicated : Prop) : Prop :=
  sameCase ∧ alreadyAdjudicated

/-- 제50조. 탄핵소추 의결 후 권한 행사 정지. -/
abbrev suspended (impeachmentVoted adjudicated : Prop) : Prop :=
  impeachmentVoted ∧ ¬ adjudicated

/-- 제54조제2항. 파면된 사람의 공무원 취임 제한. -/
abbrev barredFromOffice (removedByImpeachment : Prop) (yearsSinceDecision : Nat) : Prop :=
  removedByImpeachment ∧ yearsSinceDecision < 5

/-- 제63조제1항. 권한쟁의심판 청구기간. -/
abbrev competenceDeadline (daysSinceKnowledge daysSinceCause : Nat) : Prop :=
  daysSinceKnowledge ≤ 60 ∧ daysSinceCause ≤ 180

/-- 제69조제1항 본문·제2항. 일반 헌법소원과 제청신청 기각 후 청구기간. -/
abbrev ordinaryComplaint (daysSinceKnowledge : Nat) (withinYearOfCause : Prop) : Prop :=
  daysSinceKnowledge ≤ 90 ∧ withinYearOfCause
abbrev afterRejection (daysSinceNotice : Nat) : Prop := daysSinceNotice ≤ 30

end KoreanLaw.ConstitutionalCourt
