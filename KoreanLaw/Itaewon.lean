import KoreanLaw.Core

/-! 10ㆍ29이태원참사 피해자 권리보장과 진상규명 및 재발방지를 위한 특별법 -/

namespace KoreanLaw.Itaewon

/-- 제8조제1항. 상임위원을 포함한 조사위원회 구성. -/
abbrev inquiryMembers (total standing : Nat) := total = 9 ∧ standing = 3

/-- 제9조제1항. 최초 조사개시 결정일부터의 활동 종료 기한(연·월·일). -/
def endDate : Nat × Nat × Nat := (2027, 9, 16)

/-- 제9조제2항. 조사 완료 후 보고서·백서 작성 및 발간을 위한 연장. -/
abbrev extension (investigationComplete publicationNeed resolution : Prop)
    (priorExtensions months : Nat) :=
  investigationComplete ∧ publicationNeed ∧ resolution ∧ priorExtensions = 0 ∧ 0 < months ∧ months ≤ 3

/-- 제12조. 상임위원의 겸직 금지 대상과 위원의 정치활동 제한. -/
abbrev prohibitedPost (otherPublicPost educationalOfficer listedByCommittee : Prop) :=
  (otherPublicPost ∧ ¬ educationalOfficer) ∨ listedByCommittee
abbrev politicalRestriction (member politicalActivity : Prop) := member → ¬ politicalActivity

/-- 제13조제1항. 위원 결격사유. -/
abbrev disqualified (publicServiceBar partyMember candidateOrPreliminary subjectWhoContributed : Prop) :=
  publicServiceBar ∨ partyMember ∨ candidateOrPreliminary ∨ subjectWhoContributed

/-- 제14조제1항. 본인·배우자·전 배우자의 과거 또는 현재 친족관계. 피해자인 조사대상자는 제외. -/
abbrev excluded (selfRelated spouseRelated formerSpouseRelated subjectIsVictim : Prop) :=
  (selfRelated ∨ spouseRelated ∨ formerSpouseRelated) ∧ ¬ subjectIsVictim

/-- 제15조. 특별 규정이 없는 회의의 의결 요건. -/
abbrev vote (v : Vote) := v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제16조제1항·제2항. 의사 공개의 예외 및 피해자의 정보 제공 신청. -/
abbrev publicity (openMeeting necessityFound : Prop) := openMeeting ∨ necessityFound
abbrev mayInform (closed victimRequests : Prop) := closed ∧ victimRequests

/-- 제17조제1항. 위원을 제외한 직원 정원의 상한. -/
abbrev staff (count : Nat) := count ≤ 60

/-- 제27조제2항. 조사개시 결정 전의 사전조사. -/
abbrev preliminary (necessary beforeDecision : Prop) (days : Nat) :=
  necessary ∧ beforeDecision ∧ days ≤ 30

/-- 제31조제1항. 위원회가 고발한 사건에서 각 기산점부터의 기한(개월). -/
def investigationMonths : Nat := 3
def firstInstanceMonths : Nat := 6
def secondInstanceMonths : Nat := 3
def finalInstanceMonths : Nat := 3

/-- 제46조제1항. 조사 종료 후 종합보고서 작성과 보고. -/
abbrev report (months : Nat) (written toAssembly toPresident : Prop) :=
  months ≤ 3 ∧ written ∧ toAssembly ∧ toPresident

/-- 제49조. 활동 종료 뒤 사무처의 존속기간(개월). -/
def remainingOfficeMonths : Nat := 3

/-- 제51조제1항. 심의위원회 구성 및 제5호 위원 수의 한도. -/
abbrev reviewMembers (total chair categoryFive : Nat) :=
  total = 9 ∧ chair = 1 ∧ 3 * categoryFive ≤ total

/-- 제52조제1항. 피해자 인정 신청 형식. -/
abbrev application (written evidenceAttached toReviewCommittee : Prop) :=
  written ∧ evidenceAttached ∧ toReviewCommittee

/-- 제53조. 재심의 신청·결정 기간과 사실조사 등을 위한 한 차례의 연장. -/
def reconsiderationRequestDays : Nat := 30
def reconsiderationDecisionMonths : Nat := 2
abbrev extendDecision (foundNecessary : Prop) (priorExtensions days : Nat) :=
  foundNecessary ∧ priorExtensions = 0 ∧ 0 < days ∧ days ≤ 30

/-- 제78조의2. 피해자 또는 법정대리인이 손해와 가해자를 모두 안 날부터의 특례. -/
abbrev damagesLimitation (knowsHarm knowsWrongdoer : Prop) (yearsUnusedSinceKnowledge : Nat) :=
  knowsHarm ∧ knowsWrongdoer ∧ 5 ≤ yearsUnusedSinceKnowledge

end KoreanLaw.Itaewon
