import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 형사소송법. 심판 절차의 요건과 각 법적 효과를 조문 단위로 기록한다. -/

namespace KoreanLaw.CriminalProcedure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제11조. 정의 선언. -/
def «정의».«관련사건» : LegalTerm .criminalProcedure :=
  ⟨"관련사건", "제11조", "관련사건은 다음과 같다.\n1. 1인이 범한 수죄\n2. 수인이 공동으로 범한 죄\n3. 수인이 동시에 동일장소에서 범한 죄\n4. 범인은닉죄, 증거인멸죄, 위증죄, 허위감정통역죄 또는 장물에 관한 죄와 그 본범의 죄"⟩

/-- 제69조. 정의 선언. -/
def «정의».«구속» : LegalTerm .criminalProcedure :=
  ⟨"구속", "제69조", "본법에서 구속이라 함은 구인과 구금을 포함한다."⟩

/-- 제221조의5제2항. 설치 선언. -/
def «설치».«영장심의위원회» : Institution .criminalProcedure :=
  ⟨"영장심의위원회", "제221조의5제2항", .required, "제1항에 관한 사항을 심의하기 위하여 각 광역공소청에 영장심의위원회(이하 이 조에서 “심의위원회”라 한다)를 둔다."⟩

/-- 제471조의2제1항. 설치 선언. -/
def «설치».«형집행정지 심의위원회» : Institution .criminalProcedure :=
  ⟨"형집행정지 심의위원회", "제471조의2제1항", .required, "제471조제1항제1호의 형집행정지 및 그 연장에 관한 사항을 심의하기 위하여 각 지방공소청에 형집행정지 심의위원회(이하 이 조에서 “심의위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제1조. 법원의 직권 관할조사 의무. -/
def jurisdictionDuty {Case : Type} (mustExamineExOfficio : Case → Prop) :=
  ∀ c, mustExamineExOfficio c

/-- 제2조. 관할위반만으로 소송행위의 효력이 바뀌지 않는다. -/
def proceduralEffect {Effect : Type} (withoutDefect withDefect : Effect) :=
  withDefect = withoutDefect

/-- 제3조. 법원·수명법관의 관할구역 외 집무 요건. -/
abbrev outsideDistrict (neededToFindFacts urgent : Prop) := neededToFindFacts ∨ urgent

/-- 제4조. 피고인의 주소·거소·현재지와 범죄지, 국외의 대한민국 선박·항공기에 관한 추가 관할. -/
abbrev venue (crimeSite address residence currentPlace koreanVesselOrAircraftAbroad
    portOfRegistry firstPortAfterCrime : Prop) :=
  crimeSite ∨ address ∨ residence ∨ currentPlace ∨
  (koreanVesselOrAircraftAbroad ∧ (portOfRegistry ∨ firstPortAfterCrime))

/-- 제5조. 관련사건의 토지관할 병합 요건. -/
abbrev extendedVenue (differentVenues related jurisdictionOverOne : Prop) :=
  differentVenues ∧ related ∧ jurisdictionOverOne

/-- 제6조. 공통되는 바로 위 상급법원의 병합심리 결정 요건. -/
abbrev consolidation (differentVenues related pendingInDifferentCourts
    prosecutorRequests defendantRequests : Prop) :=
  differentVenues ∧ related ∧ pendingInDifferentCourts ∧ (prosecutorRequests ∨ defendantRequests)

/-- 제7조. 동일법원에 계속된 관련사건의 분리 이송 요건. -/
abbrev severance (differentVenues related pendingTogether needJointHearing : Prop) :=
  differentVenues ∧ related ∧ pendingTogether ∧ ¬ needJointHearing

/-- 제18조. 검사·피고인과 변호인의 기피신청 요건. -/
abbrev challenge (disqualification possibleBias byProsecutorOrDefendant byCounsel
    expressOpposition : Prop) :=
  (disqualification ∨ possibleBias) ∧ (byProsecutorOrDefendant ∨ (byCounsel ∧ ¬ expressOpposition))

/-- 제30조. 피고인·피의자를 위한 변호인선임권자. -/
inductive Appointer where
  | accused | suspect | legalRepresentative | spouse | linealRelative | sibling
  deriving Repr, DecidableEq

/-- 제33조제1항. 제6호의 형은 공소사실에 적용할 법정형이다. -/
structure Defense where
  hasCounsel : Prop
  detained : Prop
  minor : Prop
  age : Nat
  hearingAndSpeechDisabilities : Prop
  suspectedMentalDisability : Prop
  capitalOrLife : Prop
  minimumImprisonmentYears : Nat

def mandatoryDefense (d : Defense) :=
  ¬ d.hasCounsel ∧ (d.detained ∨ d.minor ∨ 70 ≤ d.age ∨ d.hearingAndSpeechDisabilities ∨
    d.suspectedMentalDisability ∨ d.capitalOrLife ∨ 3 ≤ d.minimumImprisonmentYears)

/-- 제33조제2항·제3항. 청구에 의한 선정 및 권리보호를 위한 선정 요건. -/
abbrev defenseOnRequest (unableToHire requested : Prop) := unableToHire ∧ requested
abbrev defenseForProtection (foundNecessary expresslyOpposed : Prop) :=
  foundNecessary ∧ ¬ expresslyOpposed

/-- 제34조. 접견·교통·의사에 의한 진료의 주체와 구속 요건. -/
abbrev accessToDetained (counsel prospectiveCounsel detainedAccusedOrSuspect : Prop) :=
  (counsel ∨ prospectiveCounsel) ∧ detainedAccusedOrSuspect

/-- 제66조제1항·제3항. 일 단위 기간에서 시효와 구속기간에는 별도 규칙을 쓴다. -/
def dayRule (limitation detention : Bool) : DayRule :=
  if limitation || detention then ⟨true, false⟩ else ⟨false, true⟩

/-- 제70조제1항·제3항. 제3항의 경미 사건은 일정한 주거가 없는 경우에 한정한다.
제2항의 고려사항에 대한 평가는 입력에 포함하지 않는다. -/
abbrev detentionGround (reasonableSuspicion noFixedHome evidenceRisk flightOrRisk minorCase : Prop) :=
  reasonableSuspicion ∧ (noFixedHome ∨ (¬ minorCase ∧ (evidenceRisk ∨ flightOrRisk)))

/-- 제275조의2. 피고인에 대한 유죄판결이 확정되기 전의 무죄 추정. -/
abbrev presumption (convictionFinal presumedInnocent : Prop) := ¬ convictionFinal → presumedInnocent

/-- 제283조의2. 진술 전체 또는 개별 질문에 대한 거부권 및 고지 의무. -/
abbrev silence (mayRemainSilent mayRefuseEachQuestion presidingJudgeMustInform : Prop) :=
  mayRemainSilent ∧ mayRefuseEachQuestion ∧ presidingJudgeMustInform

/-- 제307조. 사실인정의 증거 요건과 범죄사실에 대한 증명 정도. -/
abbrev proofStandard (factFound evidenceBased criminalFactFound beyondReasonableDoubt : Prop) :=
  (factFound → evidenceBased) ∧ (criminalFactFound → evidenceBased ∧ beyondReasonableDoubt)

/-- 제308조. 증명력은 법관의 자유판단에 따른다. -/
def weight {Evidence Weight : Type} (judgment : Evidence → Weight) (e : Evidence) := judgment e

/-- 제308조의2. 적법한 절차를 따르지 않은 수집에 따른 배제. -/
abbrev excludeUnlawful (dueProcess usedAsEvidence : Prop) := ¬ dueProcess → ¬ usedAsEvidence

/-- 제309조. 임의성에 의심할 만한 이유가 있는 피고인의 자백. -/
abbrev excludeInvoluntary (reasonToDoubtVoluntariness usedToConvict : Prop) :=
  reasonToDoubtVoluntariness → ¬ usedToConvict

/-- 제310조. 피고인에게 불이익한 유일의 증거인 자백. -/
abbrev excludeSoleConfession (soleAdverseEvidence usedToConvict : Prop) :=
  soleAdverseEvidence → ¬ usedToConvict

/-- 제310조의2. 전문증거의 유형과 제311조부터 제316조까지의 예외. -/
abbrev hearsayBar (substituteDocument outOfCourtReport statutoryException : Prop) :=
  (substituteDocument ∨ outOfCourtReport) ∧ ¬ statutoryException

/-- 제323조제1항. 형 선고 시 판결이유에 명시할 사항. -/
abbrev sentencingReasons (facts evidenceSummary applicationOfLaw : Prop) :=
  facts ∧ evidenceSummary ∧ applicationOfLaw

/-- 제325조. 무죄판결의 두 사유. -/
abbrev acquittalGround (constitutesCrime criminalFactsProved : Prop) :=
  ¬ constitutesCrime ∨ ¬ criminalFactsProved

/-- 제326조. 면소판결의 네 사유. -/
abbrev dischargeGround (priorFinalJudgment pardon limitationCompleted penaltyAbolished : Prop) :=
  priorFinalJudgment ∨ pardon ∨ limitationCompleted ∨ penaltyAbolished

/-- 제343조. 선고 또는 고지일부터 진행하는 상소기간 내 서면 제기. -/
abbrev filing (written inPeriodFromPronouncementOrNotice : Prop) :=
  written ∧ inPeriodFromPronouncementOrNotice

/-- 제344조제1항. 재소자의 교도소장·구치소장 또는 직무대리자에 대한 제출 특칙. -/
abbrev deemedInTime (incarcerated submittedToHeadOrDeputy inPeriod : Prop) :=
  incarcerated ∧ submittedToHeadOrDeputy ∧ inPeriod

/-- 제345조. 상소권회복 청구 요건. -/
abbrev restoration (entitled missedDeadline beyondOwnAndAgentsControl : Prop) :=
  entitled ∧ missedDeadline ∧ beyondOwnAndAgentsControl

/-- 제358조. 항소 제기기간(일). -/
def appealDays : Nat := 7

/-- 제359조. 항소장의 제출처. -/
abbrev appealForm (appealPetition submittedToOriginalCourt : Prop) :=
  appealPetition ∧ submittedToOriginalCourt

/-- 제374조. 상고 제기기간(일). -/
def finalAppealDays : Nat := 7

/-- 제375조. 상고장의 제출처. -/
abbrev finalAppealForm (finalAppealPetition submittedToOriginalCourt : Prop) :=
  finalAppealPetition ∧ submittedToOriginalCourt

end KoreanLaw.CriminalProcedure
