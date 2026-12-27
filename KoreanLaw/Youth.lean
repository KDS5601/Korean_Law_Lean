import KoreanLaw.Core

/-! 청소년 기본법 -/

namespace KoreanLaw.Youth

/-- 제3조제1호. 다른 법률에서 별도로 정할 수 있는 범위와 구분한 기본 연령. -/
abbrev youth (age : Nat) : Prop := 9 ≤ age ∧ age ≤ 24

/-- 제5조의2제3항. 청소년 관련 정책 수립 절차에서 보장할 사항. -/
abbrev policyParticipation (participationGuaranteed viewsCollected : Prop) : Prop :=
  participationGuaranteed ∨ viewsCollected

/-- 제8조의2제2항. 근로 청소년의 권익보호에 필요한 국가와 지방자치단체의 조치. -/
abbrev laborRights (education counseling publicity : Prop) : Prop :=
  education ∧ counseling ∧ publicity

/-- 제10조제3항. 위원장 포함 정원과 제4항제15호 전문가ㆍ제16호 청소년의 각각의 최소 비율.
두 위촉 구분의 인원은 각 호에 따라 따로 센다. -/
abbrev committee (chairs total experts youths : Nat) : Prop :=
  chairs = 1 ∧ chairs + experts + youths ≤ total ∧ total ≤ 30 ∧
    total ≤ 5 * experts ∧ total ≤ 5 * youths

/-- 제10조제5항. 제4항제15호부터 제17호까지 위촉위원의 임기. -/
def appointedTermYears : Nat := 2

/-- 제11조제1항. 지방청소년정책위원회 설치 또는 조례에 따른 적합한 위원회의 대행ㆍ통합 운영. -/
abbrev localCommittee (established suitable ordinance substitutes incorporates : Prop) : Prop :=
  established ∨ (suitable ∧ ordinance ∧ (substitutes ∨ incorporates))

/-- 제13조제1항. 청소년육성 기본계획 수립의 주기와 협의 후 심의 절차. -/
abbrev basicPlan (intervalYears : Nat) (reviewAfterConsultation : Prop) : Prop :=
  intervalYears = 5 ∧ reviewAfterConsultation

/-- 제14조제2항. 매년 성평등가족부장관에게 제출할 두 자료. -/
abbrev yearlySubmission (nextPlan previousResults : Prop) : Prop :=
  nextPlan ∧ previousResults

/-- 제15조의2제1항. 청소년 실태조사 주기와 결과 공표. -/
abbrev survey (intervalYears : Nat) (published : Prop) : Prop :=
  intervalYears = 3 ∧ published

/-- 제15조의2제2항. 실태조사 자료 제출 또는 의견 진술 요청에 대한 협조. -/
abbrev cooperation (dataRequest opinionRequest goodCause cooperated : Prop) : Prop :=
  (dataRequest ∨ opinionRequest) ∧ ¬ goodCause → cooperated

/-- 제16조. 매년 청소년의 달. -/
def youthMonth : Nat := 5

/-- 제21조의2제1항. 청소년지도사 자격의 필수 취소 사유. -/
abbrev mustRevoke (disqualified fraud lent transferred : Prop) : Prop :=
  disqualified ∨ fraud ∨ lent ∨ transferred

/-- 제21조의2제2항. 청소년지도사 자격 취소 전 청문. -/
abbrev revocationHearing (intendsRevocation hearing : Prop) : Prop :=
  intendsRevocation → hearing

/-- 제21조의3. 부정행위 처분을 받은 날부터 3년간의 검정 응시 제한. -/
abbrev examBar (sanctionedForCheating : Prop) (elapsedYears : Nat) : Prop :=
  sanctionedForCheating ∧ elapsedYears < 3

/-- 제24조의2제2항. 해당 시설 등 운영자가 보수교육을 이유로 하는 불리한 처우의 금지. -/
abbrev trainingProtection (attendsTraining disadvantagedForTraining : Prop) : Prop :=
  attendsTraining → ¬ disadvantagedForTraining

/-- 제28조의2제2항제3호다목. 해당 위반으로 벌금형이 확정된 경우의 금액(원)과 기간 기준.
집행유예를 포함하며 제4호에 따른 별도 결격사유는 따로 판단한다. -/
abbrev fineBar (listedViolation : Prop) (won yearsSinceFinal : Nat) : Prop :=
  listedViolation ∧ 1000000 ≤ won ∧ yearsSinceFinal < 5

/-- 제30조제1항. 청소년단체가 할 수 있는 수익사업의 요건. -/
abbrev revenueBusiness (inCharter relatedToYouthDevelopment : Prop) : Prop :=
  inCharter ∧ relatedToYouthDevelopment

/-- 제52조의2제2항. 각 호의 기관장ㆍ종사자가 직무상 위반 사실을 알게 된 경우의 신고 의무. -/
abbrev laborReport (listedStaff learnedOnDuty toMinister toLaborInspector : Prop) : Prop :=
  listedStaff ∧ learnedOnDuty → toMinister ∨ toLaborInspector

/-- 제52조의2제3항. 신고인을 식별할 수 있는 정보의 전달ㆍ공개ㆍ보도 금지. -/
abbrev reporterProtection (identifyingInformation shared disclosed published : Prop) : Prop :=
  identifyingInformation → ¬ (shared ∨ disclosed ∨ published)

/-- 제54조제2항. 기금 출연자의 용도 지정 시 특정 단체나 개인 지원 금지. -/
abbrev earmarking (specifiesPurpose particularGroup particularPerson : Prop) : Prop :=
  specifiesPurpose → ¬ (particularGroup ∨ particularPerson)

/-- 제64조의2. 두 벌칙 사유 중 하나에 해당하는지 판정한다. -/
abbrev penaltyGround (certificateOffense reporterDisclosure : Prop) : Prop :=
  certificateOffense ∨ reporterDisclosure

/-- 제65조. 제64조의 업무상 위반에 관한 양벌규정의 주의ㆍ감독 단서. -/
abbrev employerFine (workViolation dueCare supervision fined : Prop) : Prop :=
  workViolation ∧ ¬ (dueCare ∧ supervision) → fined

/-- 제66조제1항. 제1호의 보고ㆍ검사 위반 또는 제2호의 제61조 위반 시 과태료 상한(원). -/
abbrev fine (missedReport refused obstructed evaded violated61 : Prop) (won : Nat) : Prop :=
  missedReport ∨ refused ∨ obstructed ∨ evaded ∨ violated61 → won ≤ 5000000

end KoreanLaw.Youth
