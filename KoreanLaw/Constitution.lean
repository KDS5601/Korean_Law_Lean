import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대한민국헌법. 의결정족수는 다른 절차 요건과 구분한다. 날짜는 기산을 마친 경과 일수이다. -/

namespace KoreanLaw.Constitution

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제114조제1항. 설치 선언. -/
def «설치».«선거관리위원회» : Institution .constitution :=
  ⟨"선거관리위원회", "제114조제1항", .required, "선거와 국민투표의 공정한 관리 및 정당에 관한 사무를 처리하기 위하여 선거관리위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제1조. 체제와 주권의 원천에 대한 세 명제를 구별한다. -/
structure Republic (Power : Type) where
  democraticRepublic : Prop
  sovereigntyOfPeople : Prop
  fromPeople : Power → Prop

def article1 {Power : Type} (r : Republic Power) : Prop :=
  r.democraticRepublic ∧ r.sovereigntyOfPeople ∧ ∀ p, r.fromPeople p

/-- 제2조. 국적 요건의 법정주의와 법률에 따른 재외국민 보호 의무. -/
abbrev nationality (requirementsByLaw dutyToProtectAbroadByLaw : Prop) :=
  requirementsByLaw ∧ dutyToProtectAbroadByLaw

/-- 제3조. 영토의 범위. -/
def territory {Place : Type} (peninsula adjacentIslands : Place → Prop) (p : Place) :=
  peninsula p ∨ adjacentIslands p

/-- 제4조. 자유민주적 기본질서에 입각한 평화적 통일정책. -/
abbrev unification (aimForUnity democraticBasis peacefulPolicy formulated pursued : Prop) :=
  aimForUnity ∧ democraticBasis ∧ peacefulPolicy ∧ formulated ∧ pursued

/-- 제5조제1항. 국제평화 유지 노력과 침략적 전쟁의 부인. -/
abbrev peace (striveForPeace rejectAggression : Prop) := striveForPeace ∧ rejectAggression

/-- 제6조제1항. 조약과 국제법규의 국내법적 효력. -/
abbrev internationalLaw (concludedConstitutionally promulgated generallyAcceptedRule domesticEffect : Prop) :=
  ((concludedConstitutionally ∧ promulgated) ∨ generallyAcceptedRule) → domesticEffect

/-- 제7조제1항. 공무원의 봉사 및 책임. -/
abbrev service (servesAll accountableToPeople : Prop) := servesAll ∧ accountableToPeople

/-- 제8조제1항·제2항. 정당의 자유와 민주적 조직 요건. -/
abbrev parties (freeFormation pluralism democraticAims democraticOrganization democraticActivity
    organizedForParticipation : Prop) :=
  freeFormation ∧ pluralism ∧ democraticAims ∧ democraticOrganization ∧ democraticActivity ∧
  organizedForParticipation

/-- 제8조제4항. 정당해산 제소의 사유와 해산의 절차. -/
abbrev partyDissolution (aimsViolate activityViolates governmentMayPetition dissolved byCourt : Prop) :=
  ((aimsViolate ∨ activityViolates) → governmentMayPetition) ∧ (dissolved → byCourt)

/-- 제9조. 전통문화와 민족문화에 관한 국가의 노력 의무. -/
abbrev culture (preserve develop promoteNationalCulture : Prop) :=
  preserve ∧ develop ∧ promoteNationalCulture

/-- 국민의 권리 조항에서 사용하는 권리의 구분. -/
inductive Right where
  | dignity | happiness | bodilyFreedom | residence | movement | occupation | home
  | privacy | communications | conscience | religion | speech | publication | assembly
  | association | scholarship | art | property | vote | publicOffice | petition
  | fairTrial | education | work | humaneLiving | environment | health
  deriving Repr, DecidableEq

/-- 국민의 범위와 각 권리에 관한 술어는 정의를 사용하는 쪽에서 제공한다. -/
structure Rights (Person : Type) where
  citizen : Person → Prop
  holds : Person → Right → Prop

variable {Person : Type}

def Rights.guarantees (r : Rights Person) (right : Right) :=
  ∀ p, r.citizen p → r.holds p right

/-- 제10조. 인간의 존엄과 가치, 행복추구권 및 국가의 기본권 확인·보장 의무. -/
def dignity (r : Rights Person) (recognize protect : Prop) :=
  r.guarantees .dignity ∧ r.guarantees .happiness ∧ recognize ∧ protect

/-- 제11조제1항. 법 앞의 평등과 성별·종교·사회적 신분에 의한 차별 금지. -/
def equality (r : Rights Person) (equalUnderLaw discriminationOnListedGrounds : Person → Prop) :=
  (∀ p, r.citizen p → equalUnderLaw p) ∧ ∀ p, ¬ discriminationOnListedGrounds p

/-- 제12조제7항. 피고인에게 불리한 자백을 유죄 증거로 쓸 수 없는 두 사유. -/
abbrev confessionBarred (involuntary formalTrial soleAdverseEvidence : Prop) : Prop :=
  involuntary ∨ (formalTrial ∧ soleAdverseEvidence)

/-- 제12조제1항. 신체의 자유 및 법률과 적법절차 요건. -/
def liberty (r : Rights Person) (arrestDetentionSeizureSearchOrQuestioning punishmentMeasureOrForcedLabor
    statutoryBasis dueProcess : Prop) :=
  r.guarantees .bodilyFreedom ∧ (arrestDetentionSeizureSearchOrQuestioning → statutoryBasis) ∧
  (punishmentMeasureOrForcedLabor → statutoryBasis ∧ dueProcess)

/-- 제13조제1항. 국민에 대한 소추 금지와 이중처벌 금지는 별개다. -/
def legality (offenceAtAct prosecuted punishedTwice : Prop) : Prop :=
  (prosecuted → offenceAtAct) ∧ ¬ punishedTwice

/-- 제14조. 거주·이전의 자유. -/
def movement (r : Rights Person) := r.guarantees .residence ∧ r.guarantees .movement

/-- 제15조. 직업선택의 자유. -/
def occupation (r : Rights Person) := r.guarantees .occupation

/-- 제16조. 주거의 자유 및 주거 압수·수색 시 영장 제시. -/
def home (r : Rights Person) (seizureOrSearch prosecutorRequested judgeIssued presented : Prop) :=
  r.guarantees .home ∧ (seizureOrSearch → prosecutorRequested ∧ judgeIssued ∧ presented)

/-- 제17조. 사생활의 비밀과 자유. -/
def privacy (r : Rights Person) := r.guarantees .privacy

/-- 제18조. 통신의 비밀. -/
def communications (r : Rights Person) := r.guarantees .communications

/-- 제19조. 양심의 자유. -/
def conscience (r : Rights Person) := r.guarantees .conscience

/-- 제20조. 종교의 자유, 국교 부인 및 정교분리. -/
def religion (r : Rights Person) (stateReligion separation : Prop) :=
  r.guarantees .religion ∧ ¬ stateReligion ∧ separation

/-- 제21조제1항·제2항. 언론·출판·집회·결사의 자유와 허가·검열 금지. -/
def expression (r : Rights Person) (pressLicense censorship assemblyOrAssociationLicense : Prop) :=
  r.guarantees .speech ∧ r.guarantees .publication ∧ r.guarantees .assembly ∧
  r.guarantees .association ∧ ¬ pressLicense ∧ ¬ censorship ∧ ¬ assemblyOrAssociationLicense

/-- 제22조. 학문·예술의 자유와 창작자 등의 권리 보호. -/
def scholarship (r : Rights Person) (creatorsProtectedByLaw : Prop) :=
  r.guarantees .scholarship ∧ r.guarantees .art ∧ creatorsProtectedByLaw

/-- 제23조제1항·제3항. 재산권 보장 및 공공필요에 의한 수용·사용·제한. -/
def property (r : Rights Person) (interferenceForPublicNeed measuresAndCompensationByLaw
    justCompensationPaid : Prop) :=
  r.guarantees .property ∧ (interferenceForPublicNeed → measuresAndCompensationByLaw ∧ justCompensationPaid)

/-- 제24조. 법률이 정하는 바에 따른 선거권. -/
def suffrage (r : Rights Person) := r.guarantees .vote

/-- 제25조. 법률이 정하는 바에 따른 공무담임권. -/
def publicOffice (r : Rights Person) := r.guarantees .publicOffice

/-- 제26조. 법률에 따른 문서 청원권과 국가의 심사 의무. -/
def petition (r : Rights Person) (received dutyToReview : Prop) :=
  r.guarantees .petition ∧ (received → dutyToReview)

/-- 제27조제4항. 형사피고인에 대하여 무죄 추정이 적용되는 조건. -/
abbrev presumptionApplies (finalConviction : Prop) : Prop := ¬ finalConviction

/-- 제27조제1항. 헌법과 법률이 정한 법관에 의한 법률상 재판을 받을 권리. -/
def trial (r : Rights Person) := r.guarantees .fairTrial

/-- 제28조. 구금된 형사피의자 또는 형사피고인의 보상 청구 요건. -/
abbrev compensation (suspect defendant detained statutoryNonProsecution acquitted : Prop) :=
  (suspect ∨ defendant) ∧ detained ∧ (statutoryNonProsecution ∨ acquitted)

/-- 제29조제1항. 공무원의 직무상 불법행위에 대한 배상청구와 공무원의 책임. -/
abbrev stateLiability (citizen harmedByOfficialTort mayClaim officialExemptByThis : Prop) :=
  citizen ∧ harmedByOfficialTort → mayClaim ∧ ¬ officialExemptByThis

/-- 제29조제2항. 법률상 보상 외에 국가·공공단체에 대한 배상 청구의 제한. -/
abbrev additionalClaimBar (listedPerson dutyRelatedHarm : Prop) := listedPerson ∧ dutyRelatedHarm

/-- 제30조. 타인의 범죄로 생명 또는 신체에 피해를 받은 국민의 구조. -/
abbrev victimAid (citizen harmedByAnothersCrime lifeOrBody : Prop) :=
  citizen ∧ harmedByAnothersCrime ∧ lifeOrBody

/-- 제31조제1항·제3항. 능력에 따른 균등한 교육권과 의무교육 무상 원칙. -/
def education (r : Rights Person) (compulsory freeOfCharge : Prop) :=
  r.guarantees .education ∧ (compulsory → freeOfCharge)

/-- 제32조제1항·제2항. 근로의 권리·의무 및 최저임금제. -/
def work (r : Rights Person) (dutyToWork : Person → Prop) (minimumWageByLaw : Prop) :=
  r.guarantees .work ∧ (∀ p, r.citizen p → dutyToWork p) ∧ minimumWageByLaw

/-- 제33조제1항·제2항. 근로조건 향상을 위한 노동3권과 공무원에 대한 법률상 범위. -/
abbrev laborRights (worker publicOfficial designated union bargaining collectiveAction : Prop) :=
  (worker ∧ (¬ publicOfficial ∨ designated) → union ∧ bargaining ∧ collectiveAction) ∧
  (worker ∧ publicOfficial ∧ (union ∨ bargaining ∨ collectiveAction) → designated)

/-- 제34조제1항·제2항. 인간다운 생활을 할 권리와 사회보장·사회복지 증진 노력 의무. -/
def welfare (r : Rights Person) (promoteSocialSecurity promoteWelfare : Prop) :=
  r.guarantees .humaneLiving ∧ promoteSocialSecurity ∧ promoteWelfare

/-- 제35조제1항. 환경권 및 국가와 국민의 환경보전 노력 의무. -/
def environment (r : Rights Person) (stateEffort citizenEffort : Prop) :=
  r.guarantees .environment ∧ stateEffort ∧ citizenEffort

/-- 제36조. 혼인과 가족생활의 기초, 모성 보호 노력과 국민 보건. -/
def family (r : Rights Person) (personalDignity sexEquality stateGuarantee maternalProtectionEffort : Prop) :=
  personalDignity ∧ sexEquality ∧ stateGuarantee ∧ maternalProtectionEffort ∧ r.guarantees .health

/-- 제37조제2항. 제한 목적, 필요성, 법률 근거와 본질적 내용의 보존. -/
structure Restriction where
  nationalSecurity : Prop
  publicOrder : Prop
  publicWelfare : Prop
  necessary : Prop
  byStatute : Prop
  infringesEssence : Prop

def restrictionTest (r : Restriction) : Prop :=
  (r.nationalSecurity ∨ r.publicOrder ∨ r.publicWelfare) ∧
  r.necessary ∧ r.byStatute ∧ ¬ r.infringesEssence

/-- 제38조. 법률에 따른 납세의 의무. -/
def taxation (citizen statutoryTaxDuty : Person → Prop) := ∀ p, citizen p → statutoryTaxDuty p

/-- 제39조. 법률에 따른 국방의 의무와 병역의무 이행으로 인한 불이익 금지. -/
def defense (citizen statutoryDefenseDuty disadvantageDueToService : Person → Prop) :=
  (∀ p, citizen p → statutoryDefenseDuty p) ∧ ∀ p, ¬ disadvantageDueToService p

/-- 제40조. 입법권의 귀속. -/
def legislativePower {Organ : Type} (holder assembly : Organ) := holder = assembly

/-- 제41조제2항. 법정 의원 정수의 하한. -/
abbrev assemblySize (seats : Nat) : Prop := 200 ≤ seats

/-- 제42조. 국회의원의 임기(년). -/
def assemblyTermYears : Nat := 4

/-- 제43조. 법률로 정한 직의 겸직 금지. -/
abbrev concurrentOffice (listedByStatute holdsConcurrently : Prop) := listedByStatute → ¬ holdsConcurrently

/-- 제44조제1항. 회기 중 국회의원의 불체포특권. -/
abbrev parliamentaryProtection (inSession caughtInAct assemblyConsent : Prop) :=
  inSession ∧ ¬ caughtInAct ∧ ¬ assemblyConsent

/-- 제44조제2항. 회기 중 석방 요구의 요건. -/
abbrev sessionRelease (heldBeforeSession caughtInAct assemblyRequests : Prop) :=
  heldBeforeSession ∧ ¬ caughtInAct ∧ assemblyRequests

/-- 제45조. 국회의 직무상 발언과 표결에 대한 국회 밖 면책. -/
abbrev speechImmunity (inAssembly inOffice speech vote : Prop) := inAssembly ∧ inOffice ∧ (speech ∨ vote)

/-- 제46조제1항·제2항. 청렴과 국가이익 우선 및 양심에 따른 직무. -/
abbrev memberDuties (integrity nationalInterestFirst conscienceGuided : Prop) :=
  integrity ∧ nationalInterestFirst ∧ conscienceGuided

/-- 제47조제1항·제3항. 임시회 요구의 주체와 대통령 요구 시 명시 사항. -/
abbrev extraordinaryRequest (total signers : Nat) (president periodGiven reasonGiven : Prop) :=
  (president ∧ periodGiven ∧ reasonGiven) ∨
  (0 < total ∧ signers ≤ total ∧ total ≤ 4 * signers)

/-- 제47조제2항. 회기 일수의 상한. -/
abbrev sessionLimit (regular : Bool) : Nat := if regular then 100 else 30

/-- 제48조. 의장단 선출 인원. -/
abbrev chairCounts (speaker deputies : Nat) := speaker = 1 ∧ deputies = 2

/-- 제49조. 특별 규정이 없을 때만 쓰는 일반 의결 요건. -/
abbrev ordinary (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제50조제1항. 회의 공개의 예외 사유. -/
abbrev closedMeeting (present yes : Nat) (speakerFindsSecurityNeed : Prop) :=
  (yes ≤ present ∧ majority yes present) ∨ speakerFindsSecurityNeed

/-- 제51조. 임기 만료 전에는 회기 내 미의결만으로 폐기되지 않는다. -/
abbrev pendingBill (termEnded undecided lapsedDueToSession : Prop) :=
  ¬ termEnded ∧ undecided → ¬ lapsedDueToSession

/-- 제52조. 법률안 제출 주체. -/
inductive BillSponsor where
  | member | government
  deriving Repr, DecidableEq

/-- 제53조제2항·제3항. 이의가 있을 때의 재의 요구. -/
abbrev returnBill (days : Nat) (writtenObjections wholeBill unmodified : Prop) :=
  days ≤ 15 ∧ writtenObjections ∧ wholeBill ∧ unmodified

/-- 제53조제4항. 전과 같은 의결을 위한 인원 요건. -/
abbrev overrideVote (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ twoThirds v.yes v.present

/-- 제53조제5항. 이송 후 15일 내 공포 및 재의 요구가 모두 없었던 경로. -/
abbrev confirmedByInaction (periodElapsed proclaimedInTime returnedInTime : Prop) :=
  periodElapsed ∧ ¬ proclaimedInTime ∧ ¬ returnedInTime

/-- 제53조제7항. 특별 규정이 없는 법률의 공포 후 시행 대기 일수. -/
def defaultWaitingDays : Nat := 20

/-- 제54조제2항. 회계연도 개시일에서 거꾸로 센 일수. -/
abbrev budgetDeadlines (submissionLead approvalLead : Nat) :=
  90 ≤ submissionLead ∧ 30 ≤ approvalLead

/-- 제55조. 계속비와 예비비의 의결 및 승인. -/
abbrev multiyear (requiredAcrossYears yearsSet assemblyVote : Prop) :=
  requiredAcrossYears → yearsSet ∧ assemblyVote
abbrev reserve (voteOnTotal spent nextAssemblyApproval : Prop) :=
  voteOnTotal ∧ (spent → nextAssemblyApproval)

/-- 제56조. 예산 변경 필요가 있을 때의 추가경정예산안 제출 권한. -/
abbrev supplementaryBudget (changeNeeded governmentMaySubmit : Prop) := changeNeeded → governmentMaySubmit

/-- 제57조. 정부 동의가 필요한 지출예산 변경. -/
abbrev budgetIncrease (increase newItem governmentConsent : Prop) := increase ∨ newItem → governmentConsent

/-- 제58조. 국채와 예산 외 국가부담계약에 대한 사전 의결. -/
abbrev debt (bond extraBudgetaryContract priorVote : Prop) := bond ∨ extraBudgetaryContract → priorVote

/-- 제59조. 조세 종목과 세율의 법정주의. -/
abbrev taxesByLaw (typesByLaw ratesByLaw : Prop) := typesByLaw ∧ ratesByLaw

/-- 제60조제1항. 체결·비준에 관한 국회 동의권의 대상 조약. -/
inductive ConsentTreaty where
  | mutualAidOrSecurity | importantInternationalOrganization | friendshipCommerceNavigation
  | limitsSovereignty | peace | significantFinancialBurden | legislativeMatter
  deriving Repr, DecidableEq

/-- 제61조제1항. 국회의 국정감사·조사 및 자료·증언 요구 권한. -/
abbrev oversight (mayAudit mayInvestigate mayRequestDocuments mayRequestTestimonyOrOpinion : Prop) :=
  mayAudit ∧ mayInvestigate ∧ mayRequestDocuments ∧ mayRequestTestimonyOrOpinion

/-- 제62조제2항. 출석·답변 요구 및 국무총리·국무위원의 대리 출석·답변. -/
abbrev appearance (requested personalAppearanceAndAnswer pmOrMinister substituteAppearsAndAnswers : Prop) :=
  requested → personalAppearanceAndAnswer ∨ (pmOrMinister ∧ substituteAppearsAndAnswers)

/-- 제63조제2항. 해임건의 인원 요건. -/
abbrev dismissalMotion (signers : Nat) (v : Vote) : Prop :=
  v.valid ∧ signers ≤ v.total ∧ v.total ≤ 3 * signers ∧ majority v.yes v.total

/-- 제64조제3항. 의원 제명 인원 요건. -/
abbrev expulsion (v : Vote) : Prop := v.valid ∧ twoThirds v.yes v.total

/-- 제65조제2항 본문. 대통령 이외의 탄핵소추 인원 요건. -/
abbrev impeachmentMotion (signers : Nat) (v : Vote) : Prop :=
  v.valid ∧ signers ≤ v.total ∧ v.total ≤ 3 * signers ∧ majority v.yes v.total

/-- 제65조제2항 단서. 소추안의 발의와 의결을 따로 검사한다. -/
abbrev presidentialMotion (signers : Nat) (v : Vote) : Prop :=
  signers ≤ v.total ∧ majority signers v.total ∧ v.valid ∧ twoThirds v.yes v.total

/-- 제65조제3항에서 정한 권한행사 정지 기간. -/
abbrev suspended (impeached decisionMade : Prop) := impeached ∧ ¬ decisionMade

/-- 제66조제1항. 국가원수 및 대외 대표. -/
abbrev president (headOfState representsAbroad : Prop) := headOfState ∧ representsAbroad

/-- 제67조제3항. 단독 후보의 득표 하한은 투표자 수가 아닌 선거권자 총수 기준이다. -/
abbrev soleCandidate (electors votes : Nat) :=
  0 < electors ∧ votes ≤ electors ∧ electors ≤ 3 * votes

/-- 제67조제4항. 연령은 선거일 기준이다. -/
abbrev candidateRequirements (age : Nat) (assemblyEligible : Prop) := assemblyEligible ∧ 40 ≤ age

/-- 제68조. 임기만료 전과 궐위 등 사유 발생 후의 선거 기한. -/
abbrev regularElection (daysBefore : Nat) := 40 ≤ daysBefore ∧ daysBefore ≤ 70
abbrev vacancyElection (daysAfter : Nat) := daysAfter ≤ 60

/-- 제69조. 취임 시 헌법에 정한 선서. -/
abbrev oath (takingOffice takesPrescribedOath : Prop) := takingOffice → takesPrescribedOath

/-- 제70조. 대통령 임기와 중임 제한. -/
abbrev presidentialTerm (years priorTerms : Nat) := years = 5 ∧ priorTerms = 0

/-- 제71조. 권한대행 사유와 국무총리·법정순위 국무위원 순서. -/
abbrev actingPresidentGround (vacancy unableToAct : Prop) := vacancy ∨ unableToAct
def actingOrder {Officer : Type} (primeMinister : Officer) (statutoryOrder : List Officer) :=
  primeMinister :: statutoryOrder

/-- 제72조. 국가안위에 관한 중요정책의 국민투표 회부 요건. -/
abbrev policyReferendum (importantNationalSecurityPolicy presidentFindsNecessary : Prop) :=
  importantNationalSecurityPolicy ∧ presidentFindsNecessary

/-- 제73조. 대통령의 조약·외교·선전·강화 권한. -/
inductive ForeignPower where
  | concludeTreaty | ratifyTreaty | accredit | receive | dispatch | declareWar | concludePeace
  deriving Repr, DecidableEq

/-- 제74조제1항. 헌법과 법률에 따른 통수권. -/
abbrev command (byPresident underConstitution underLaw : Prop) := byPresident ∧ underConstitution ∧ underLaw

/-- 제75조. 대통령령의 구체적 위임 또는 집행상 필요. -/
abbrev decree (specificDelegation neededToExecuteLaw : Prop) := specificDelegation ∨ neededToExecuteLaw

/-- 제76조제1항. 긴급 재정·경제 조치의 요건과 범위. -/
abbrev emergencyEconomicMeasure (listedCrisis securityOrPublicOrder urgent cannotAwaitAssembly
    minimumNecessary : Prop) :=
  listedCrisis ∧ securityOrPublicOrder ∧ urgent ∧ cannotAwaitAssembly ∧ minimumNecessary

/-- 제77조제5항. 국회의 해제 요구에 따른 대통령의 계엄 해제 의무 발생 요건. -/
abbrev mustLiftMartialLaw (request : Vote) := request.valid ∧ majority request.yes request.total

/-- 제78조. 헌법과 법률에 따른 공무원 임면. -/
abbrev appointmentOrDismissal (byPresident constitutional statutory : Prop) :=
  byPresident ∧ constitutional ∧ statutory

/-- 제79조제2항. 일반사면에 대한 국회 동의. -/
abbrev generalPardon (grant assemblyConsent : Prop) := grant → assemblyConsent

/-- 제80조. 법률에 따른 대통령의 영전 수여. -/
abbrev honor (presidentialAward prescribedByLaw : Prop) := presidentialAward ∧ prescribedByLaw

/-- 제81조. 국회에 대한 대통령의 의견 표시 방법. -/
inductive PresidentialCommunication where
  | speechInAssembly | writtenLetter
  deriving Repr, DecidableEq

/-- 제82조. 국법상 행위의 문서와 부서. -/
abbrev stateAct (written primeMinisterCountersigns relevantMinistersCountersign : Prop) :=
  written ∧ primeMinisterCountersigns ∧ relevantMinistersCountersign

/-- 제83조. 대통령의 겸직 금지 대상. -/
abbrev incompatibleWithPresidency (primeMinister cabinetMember ministryHead otherListedPost : Prop) :=
  primeMinister ∨ cabinetMember ∨ ministryHead ∨ otherListedPost

/-- 제84조. 대통령 재직 중 형사소추 제한의 범위. -/
abbrev presidentialImmunity (inOffice insurrection externalAggressionOffence : Prop) :=
  inOffice ∧ ¬ (insurrection ∨ externalAggressionOffence)

/-- 제85조. 전직대통령 신분과 예우에 관한 법률 유보. -/
abbrev formerPresident (statusByLaw treatmentByLaw : Prop) := statusByLaw ∧ treatmentByLaw

/-- 제86조제1항. 국무총리 임명 절차. -/
abbrev primeMinisterAppointment (assemblyConsent appointedByPresident : Prop) :=
  assemblyConsent ∧ appointedByPresident

/-- 제87조제1항. 국무위원 임명 절차. -/
abbrev cabinetAppointment (recommendedByPM appointedByPresident : Prop) :=
  recommendedByPM ∧ appointedByPresident

/-- 제88조제2항. 대통령·국무총리와 별도로 세는 국무위원 수. -/
abbrev ministers (n : Nat) := 15 ≤ n ∧ n ≤ 30

/-- 제89조. 열거된 국무회의 필수 심의사항. -/
abbrev cabinetDeliberation (listedMatter mustDeliberate : Prop) := listedMatter → mustDeliberate

/-- 제90조제1항. 국가원로자문회의를 둘 수 있다. -/
abbrev eldersCouncil (established composedOfElders advisesPresident : Prop) :=
  established → composedOfElders ∧ advisesPresident

/-- 제91조제1항. 국가안전보장회의 설치 및 국무회의 심의 전 자문. -/
abbrev securityCouncil (established adviceBeforeCabinet : Prop) := established ∧ adviceBeforeCabinet

/-- 제92조제1항. 민주평화통일자문회의의 자문 목적. -/
abbrev peaceCouncil (established advisesOnPeacefulUnification : Prop) :=
  established → advisesOnPeacefulUnification

/-- 제93조제1항. 국민경제자문회의의 자문 목적. -/
abbrev economyCouncil (established advisesOnNationalEconomy : Prop) :=
  established → advisesOnNationalEconomy

/-- 제94조. 행정각부의 장 임명. -/
abbrev ministryHead (cabinetMember recommendedByPM appointedByPresident : Prop) :=
  cabinetMember ∧ recommendedByPM ∧ appointedByPresident

/-- 제95조. 총리령·부령의 발령 근거. -/
abbrev ordinance (withinRemit byStatute byDecree exOfficio : Prop) :=
  withinRemit ∧ (byStatute ∨ byDecree ∨ exOfficio)

/-- 제96조. 행정각부에 관한 법률 유보. -/
abbrev ministries (creationByLaw organizationByLaw scopeByLaw : Prop) :=
  creationByLaw ∧ organizationByLaw ∧ scopeByLaw

/-- 제97조. 감사원의 소속과 임무. -/
abbrev auditBoard (underPresident auditAccounts inspectDuties : Prop) :=
  underPresident ∧ auditAccounts ∧ inspectDuties

/-- 제98조. 감사위원 수에는 원장을 포함한다. 원장과 감사위원의 임기·중임 한도는 같다. -/
abbrev auditBoardSize (n : Nat) := 5 ≤ n ∧ n ≤ 11
abbrev auditorTerm (years priorTerms : Nat) := years = 4 ∧ priorTerms ≤ 1

/-- 제99조. 결산 검사 및 결과 보고. -/
abbrev auditReport (annualInspection reportToPresident reportToNextAssembly : Prop) :=
  annualInspection ∧ reportToPresident ∧ reportToNextAssembly

/-- 제100조. 감사원 관련 법률 유보 사항. -/
abbrev auditStatute (organization scope qualifications officialsCovered otherRequirements : Prop) :=
  organization ∧ scope ∧ qualifications ∧ officialsCovered ∧ otherRequirements

/-- 제101조제1항. 법관으로 구성된 법원에 사법권이 속한다. -/
abbrev judicialPower (heldByCourts composedOfJudges : Prop) := heldByCourts ∧ composedOfJudges

/-- 제102조제1항·제2항 본문. 대법원 부 설치 가능성과 대법관 설치. -/
abbrev supremeCourt (mayEstablishDivisions hasJustices : Prop) := mayEstablishDivisions ∧ hasJustices

/-- 제103조. 법관의 독립. -/
abbrev independence (underConstitution underStatutes accordingToConscience independent : Prop) :=
  underConstitution ∧ underStatutes ∧ accordingToConscience ∧ independent

/-- 제104조. 직위별 임명 절차. -/
abbrev chiefJusticeAppointment (assemblyConsent byPresident : Prop) := assemblyConsent ∧ byPresident
abbrev justiceAppointment (chiefRecommends assemblyConsent byPresident : Prop) :=
  chiefRecommends ∧ assemblyConsent ∧ byPresident
abbrev judgeAppointment (justicesCouncilConsent byChiefJustice : Prop) :=
  justicesCouncilConsent ∧ byChiefJustice

/-- 제105조. 대법원장의 중임 제한과 각 직위의 임기. -/
abbrev chiefJusticeTerm (years priorTerms : Nat) := years = 6 ∧ priorTerms = 0
def supremeJusticeYears : Nat := 6
def otherJudgeYears : Nat := 10

/-- 제106조제1항. 법관의 파면 및 불리한 처분에 관한 제한. -/
abbrev judicialTenure (removed impeachment sentenceAtLeastConfinement adverseTreatment discipline : Prop) :=
  (removed → impeachment ∨ sentenceAtLeastConfinement) ∧ (adverseTreatment → discipline)

/-- 제107조제1항. 위헌 여부가 재판의 전제인 경우의 제청과 재판. -/
abbrev referral (constitutionalityPrerequisite refersToCourt followsDecision : Prop) :=
  constitutionalityPrerequisite → refersToCourt ∧ followsDecision

/-- 제108조. 대법원규칙의 한계와 대상. -/
abbrev courtRule (contraryToStatute procedure internalDiscipline administration : Prop) :=
  ¬ contraryToStatute ∧ (procedure ∨ internalDiscipline ∨ administration)

/-- 제109조. 예외는 심리에만 적용되며 판결 공개는 유지된다. -/
abbrev openTrial (hearingPublic judgmentPublic riskToListedInterest courtOrder : Prop) :=
  judgmentPublic ∧ (hearingPublic ∨ (riskToListedInterest ∧ courtOrder))

/-- 제110조제2항. 군사법원 상고심의 관할. -/
def militaryAppeal {Court : Type} (forum supreme : Court) := forum = supreme

/-- 제111조제2항·제3항. 헌법재판소 구성. -/
abbrev courtComposition (total elected nominated : Nat) :=
  total = 9 ∧ elected = 3 ∧ nominated = 3

/-- 제112조제1항·제2항. 헌법재판소 재판관 임기 및 정치활동 금지. -/
abbrev constitutionalJudge (years : Nat) (partyMember politicalActivity : Prop) :=
  years = 6 ∧ ¬ partyMember ∧ ¬ politicalActivity

/-- 제113조제1항. 위헌·탄핵·정당해산 결정 및 헌법소원 인용에 필요한 찬성 수. -/
abbrev constitutionalCourtVotes (yes : Nat) := 6 ≤ yes

/-- 제114조제2항·제3항. 중앙선거관리위원회 위원 구성과 임기. -/
abbrev electionCommission (appointed elected nominated years : Nat) :=
  appointed = 3 ∧ elected = 3 ∧ nominated = 3 ∧ years = 6

/-- 제115조. 선거·국민투표 사무 지시 및 행정기관의 응할 의무. -/
abbrev electionInstruction (necessaryForElectionOrVote mayDirect received dutyToComply : Prop) :=
  (necessaryForElectionOrVote → mayDirect) ∧ (received → dutyToComply)

/-- 제116조제1항. 선거운동의 관리와 기회 균등. -/
abbrev campaign (managedByCommission withinStatute equalOpportunity : Prop) :=
  managedByCommission ∧ withinStatute ∧ equalOpportunity

/-- 제117조제1항. 주민복리, 재산관리와 법령 범위 안의 자치 규정 제정권. -/
abbrev localAutonomy (residentWelfare managesProperty mayMakeRulesWithinLaw : Prop) :=
  residentWelfare ∧ managesProperty ∧ mayMakeRulesWithinLaw

/-- 제118조제1항. 지방자치단체의 의회 설치. -/
def localCouncils {LocalGovernment : Type} (hasCouncil : LocalGovernment → Prop) :=
  ∀ g, hasCouncil g

/-- 제119조제1항. 개인과 기업의 경제상 자유와 창의 존중. -/
abbrev economicOrder (individualFreedom individualCreativity enterpriseFreedom enterpriseCreativity : Prop) :=
  individualFreedom ∧ individualCreativity ∧ enterpriseFreedom ∧ enterpriseCreativity

/-- 제120조제1항. 열거된 자원의 채취·개발·이용 특허. -/
abbrev resourceConcession (listedResource byLaw fixedDuration : Prop) :=
  listedResource ∧ byLaw ∧ fixedDuration

/-- 제121조제1항. 경자유전 원칙 달성 노력과 소작제도 금지. -/
abbrev farmland (effortForOwnerCultivation tenancySystem : Prop) :=
  effortForOwnerCultivation ∧ ¬ tenancySystem

/-- 제122조. 국토의 효율적·균형 있는 이용·개발·보전을 위한 제한과 의무. -/
abbrev landMeasures (statutory necessary forBalancedEfficientUseDevelopmentPreservation : Prop) :=
  statutory ∧ necessary ∧ forBalancedEfficientUseDevelopmentPreservation

/-- 제123조제1항. 농업·어업 보호·육성을 위한 계획 수립과 시행. -/
abbrev ruralPlans (adopt implement : Prop) := adopt ∧ implement

/-- 제124조. 건전한 소비와 품질 향상을 위한 소비자보호운동 보장. -/
abbrev consumerMovement (guidesConsumption promotesQuality guaranteedByLaw : Prop) :=
  guidesConsumption ∧ promotesQuality → guaranteedByLaw

/-- 제125조. 대외무역의 육성과 규제·조정 권한. -/
abbrev trade (promote mayRegulate mayCoordinate : Prop) := promote ∧ mayRegulate ∧ mayCoordinate

/-- 제126조. 사영기업의 국·공유화 또는 경영 통제·관리의 예외 요건. -/
abbrev enterpriseException (prescribedByLaw urgentDefenseNeed urgentEconomicNeed : Prop) :=
  prescribedByLaw ∧ (urgentDefenseNeed ∨ urgentEconomicNeed)

/-- 제127조제1항·제2항. 국민경제 발전 노력 및 국가표준제도 확립. -/
abbrev innovation (effortThroughScienceInformationAndHumanResources nationalStandards : Prop) :=
  effortThroughScienceInformationAndHumanResources ∧ nationalStandards

/-- 제128조제1항. 발의 당시 재적 수와 의결 당시 재적 수는 서로 독립이다. -/
abbrev amendmentProposed (president : Prop) (total signers : Nat) :=
  president ∨ (0 < total ∧ signers ≤ total ∧ majority signers total)

/-- 제128조제2항. 제안 당시 대통령에게 적용되지 않는 개정의 범위. -/
abbrev incumbentExcluded (extendsTerm changesReelection : Prop) := extendsTerm ∨ changesReelection

/-- 제129조. 헌법개정안의 공고 기간. -/
abbrev amendmentNotice (days : Nat) := 20 ≤ days

/-- 제130조제1항. 공고일로부터 의결까지의 일수 및 국회의 찬성 수. -/
abbrev amendmentVote (days : Nat) (v : Vote) :=
  days ≤ 60 ∧ v.valid ∧ twoThirds v.yes v.total

/-- 제130조제2항. 국회 의결 후 국민투표까지의 일수 및 투표·찬성 수. -/
abbrev referendum (days : Nat) (v : Vote) :=
  days ≤ 30 ∧ v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제130조제3항. 국민투표에서 필요한 찬성을 얻은 때의 확정과 즉시 공포 의무. -/
abbrev amendmentEffect (approved confirmed dutyToPromulgateImmediately : Prop) :=
  approved → confirmed ∧ dutyToPromulgateImmediately

end KoreanLaw.Constitution
