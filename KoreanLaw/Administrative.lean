import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 행정기본법. 각 조가 정하는 요건과 효과를 따로 둔다. -/

namespace KoreanLaw.Administrative

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«법령등» : LegalTerm .administrative :=
  ⟨"법령등", "제2조제1호", "“법령등”이란 다음 각 목의 것을 말한다.\n가. 법령: 다음의 어느 하나에 해당하는 것\n1) 법률 및 대통령령ㆍ총리령ㆍ부령\n2) 국회규칙ㆍ대법원규칙ㆍ헌법재판소규칙ㆍ중앙선거관리위원회규칙 및 감사원규칙\n3) 1) 또는 2)의 위임을 받아 중앙행정기관(「정부조직법」 및 그 밖의 법률에 따라 설치된 중앙행정기관을 말한다. 이하 같다)의 장, 국회의장, 대법원장, 헌법재판소장, 중앙선거관리위원회위원장, 감사원장 등이 정한 훈령ㆍ예규 및 고시 등 행정규칙\n나. 자치법규: 지방자치단체의 조례 및 규칙"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«행정청» : LegalTerm .administrative :=
  ⟨"행정청", "제2조제2호", "“행정청”이란 다음 각 목의 자를 말한다.\n가. 행정에 관한 의사를 결정하여 표시하는 국가 또는 지방자치단체의 기관\n나. 그 밖에 법령등에 따라 행정에 관한 의사를 결정하여 표시하는 권한을 가지고 있거나 그 권한을 위임 또는 위탁받은 공공단체 또는 그 기관이나 사인(私人)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«당사자» : LegalTerm .administrative :=
  ⟨"당사자", "제2조제3호", "“당사자”란 처분의 상대방을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«처분» : LegalTerm .administrative :=
  ⟨"처분", "제2조제4호", "“처분”이란 행정청이 구체적 사실에 관하여 행하는 법 집행으로서 공권력의 행사 또는 그 거부와 그 밖에 이에 준하는 행정작용을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«제재처분» : LegalTerm .administrative :=
  ⟨"제재처분", "제2조제5호", "“제재처분”이란 법령등에 따른 의무를 위반하거나 이행하지 아니하였음을 이유로 당사자에게 의무를 부과하거나 권익을 제한하는 처분을 말한다. 다만, 제30조제1항 각 호에 따른 행정상 강제는 제외한다."⟩

/-- 제24조제1항. 정의 선언. -/
def «정의».«인허가의제» : LegalTerm .administrative :=
  ⟨"인허가의제", "제24조제1항", "이 절에서 “인허가의제”란 하나의 인허가(이하 “주된 인허가”라 한다)를 받으면 법률로 정하는 바에 따라 그와 관련된 여러 인허가(이하 “관련 인허가”라 한다)를 받은 것으로 보는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제1조. 행정의 민주성·적법성 확보, 적정성·효율성 향상과 국민의 권익 보호라는 목적. -/
structure Purpose where
  secureDemocracy : Prop
  secureLegality : Prop
  improvePropriety : Prop
  improveEfficiency : Prop
  contributeToRightsProtection : Prop

/-- 제2조제1호. 법령등의 구성. -/
inductive Instrument where
  | statute | presidentialDecree | primeMinisterialOrdinance | ministerialOrdinance
  | assemblyRule | supremeCourtRule | constitutionalCourtRule | electionCommissionRule
  | auditBoardRule | delegatedAdministrativeRule | localOrdinance | localRule
  deriving Repr, DecidableEq

/-- 제2조제5호. 제재처분에서 행정상 강제는 제외한다. -/
abbrev sanction (disposition forBreachOrNonperformance imposesDuty limitsRights coercion : Prop) :=
  disposition ∧ forBreachOrNonperformance ∧ (imposesDuty ∨ limitsRights) ∧ ¬ coercion

/-- 제3조. 국가 및 지방자치단체의 책무. -/
abbrev publicDuties (dueProcess fair rational continuousImprovement : Prop) :=
  dueProcess ∧ fair ∧ rational ∧ continuousImprovement

/-- 제4조제1항·제2항. 적극 행정과 이를 위한 여건·시책 및 조치. -/
abbrev activeAdministration (promotePublicInterest createConditions implementPolicies : Prop) :=
  promotePublicInterest ∧ createConditions ∧ implementPolicies

/-- 제5조제1항. 다른 법률에 특별 규정이 없는 경우의 적용. -/
abbrev appliesByDefault (specialRule applyThisAct : Prop) := ¬ specialRule → applyThisAct

/-- 제6조제1항. 기간 계산에 관한 특별 규정이 없으면 민법을 준용한다. -/
abbrev periodFallback (specialRule followCivilLaw : Prop) := ¬ specialRule → followCivilLaw

/-- 제6조제2항. 권익 제한·의무 지속 기간에서 국민에게 불리하지 않을 때의 특칙.
특칙이 적용되지 않는 경우의 규칙은 이 함수에서 결정하지 않는다. -/
def restrictivePeriod? (restrictionOrDuty unfavorable : Bool) : Option DayRule :=
  if restrictionOrDuty && !unfavorable then some ⟨true, false⟩ else none

/-- 제7조제1호. 공포일부터 시행하는 경우. -/
def immediateEffectiveDate (promulgation : Nat) := promulgation

/-- 제7조제2호·제3호. 공포 후 일정 기간 경과 시 공포일 불산입, 휴일 연장 없음. -/
def waitingPeriod : DayRule := ⟨false, false⟩

/-- 제7조의2. 다른 정함이 없을 때 출생일을 산입한 만 개월 수로부터 구한 연수. -/
def ageYears (completedMonths : Nat) := completedMonths / 12
abbrev mayUseMonths (completedMonths : Nat) := completedMonths < 12

/-- 제8조. 법률 위반 금지 및 법률 근거가 요구되는 경우. -/
abbrev legality (violatesStatute restrictsRights imposesDuty significantImpact statutoryBasis : Prop) :=
  ¬ violatesStatute ∧ ((restrictsRights ∨ imposesDuty ∨ significantImpact) → statutoryBasis)

/-- 제9조. 합리적 이유 없는 차별의 금지. -/
abbrev equality (differentialTreatment reasonableGround : Prop) :=
  differentialTreatment → reasonableGround

/-- 제10조. 세 가지 비례 원칙. 이익 형량의 결론은 별도 명제로 둔다. -/
abbrev proportionality (effectiveAndSuitable minimumNecessary harmNoGreaterThanPublicBenefit : Prop) :=
  effectiveAndSuitable ∧ minimumNecessary ∧ harmNoGreaterThanPublicBenefit

/-- 제11조. 성실한 의무 수행 및 권한의 남용·일탈 금지. -/
abbrev properExercise (faithful abuse beyondAuthority : Prop) := faithful ∧ ¬ abuse ∧ ¬ beyondAuthority

/-- 제12조제1항. 보호 의무 발생 요건과 공익 또는 제3자 이익의 예외. -/
abbrev trustProtection (legitimateReasonableTrust seriousPublicRisk seriousThirdPartyRisk : Prop) :=
  legitimateReasonableTrust ∧ ¬ (seriousPublicRisk ∨ seriousThirdPartyRisk)

/-- 제12조제2항. 장기간의 권한 불행사 후 그 행사가 금지되는 요건. -/
abbrev exerciseBar (opportunity longInaction justifiedBelief seriousPublicRisk seriousThirdPartyRisk : Prop) :=
  opportunity ∧ longInaction ∧ justifiedBelief ∧ ¬ (seriousPublicRisk ∨ seriousThirdPartyRisk)

/-- 제13조. 의무 부과와 행정작용 사이의 실질적 관련성. -/
abbrev connection (imposesDuty substantialConnection : Prop) := imposesDuty → substantialConnection

/-- 제14조제1항. 시행 전 완성·종결된 관계에 대한 신법 적용 제한. -/
abbrev nonRetroactivity (completedBefore specialRule applyNew : Prop) :=
  completedBefore ∧ ¬ specialRule → ¬ applyNew

/-- 제14조제2항. 신청에 따른 처분에서 처분 당시 법령등을 따르는 원칙. -/
abbrev lawAtDisposition (onApplication specialRule exceptionalDifficulty applyCurrent : Prop) :=
  onApplication ∧ ¬ specialRule ∧ ¬ exceptionalDifficulty → applyCurrent

/-- 제14조제3항. 제재처분의 기준과 행위 후 경한 변경의 단서. -/
def sanctionLaw (specialRule : Bool) (change : Change) : ApplicableLaw :=
  if specialRule then .special else match change with
    | .abolished | .lighter => .later
    | .unchanged | .heavier => .atAct

/-- 제15조. 취소·철회는 권한 있는 기관에 의한 경우를 뜻한다. -/
abbrev treatedAsEffective (void cancelled withdrawn expired : Prop) :=
  ¬ void ∧ ¬ (cancelled ∨ withdrawn ∨ expired)

/-- 제16조. 결격사유를 정하는 근거와 기준. -/
abbrev disqualification (byStatute clearNeed minimumOnly substantialRelation balance : Prop) :=
  byStatute ∧ clearNeed ∧ minimumOnly ∧ substantialRelation ∧ balance

/-- 제17조제1항·제2항. 부관을 붙일 수 있는 처분의 범위. -/
abbrev mayAttach (discretion statutoryBasis : Prop) := discretion ∨ (¬ discretion ∧ statutoryBasis)

/-- 제17조제3항. 기존 처분에 새로 부관을 붙이거나 변경하는 요건. -/
abbrev laterAttachment (attachable statutoryBasis consent changedCircumstancesDefeatPurpose : Prop) :=
  attachable ∧ (statutoryBasis ∨ consent ∨ changedCircumstancesDefeatPurpose)

/-- 제17조제4항. 부관의 내용에 관한 세 요건. -/
abbrev attachmentTerms (consistentWithPurpose substantiallyRelated minimumNecessary : Prop) :=
  consistentWithPurpose ∧ substantiallyRelated ∧ minimumNecessary

/-- 제18조제1항. 위법·부당한 처분에 대한 소급취소와 정당한 사유가 있는 장래취소. -/
abbrev cancellation (illegalOrImproper prospective justCause : Prop) :=
  illegalOrImproper ∧ (prospective → justCause)

/-- 제18조제2항. 수익적 처분 취소 시 비교·형량 의무의 발생 요건. -/
abbrev mustWeighOnCancellation (beneficial fraud knewIllegality grosslyNegligentIgnorance : Prop) :=
  beneficial ∧ ¬ (fraud ∨ knewIllegality ∨ grosslyNegligentIgnorance)

/-- 제19조. 적법한 처분의 장래 철회 사유 및 형량 의무. -/
abbrev withdrawal (lawful prospective statutoryGround noLongerNecessary importantPublicNeed weighed : Prop) :=
  lawful ∧ prospective ∧ (statutoryGround ∨ noLongerNecessary ∨ importantPublicNeed) ∧ weighed

/-- 제20조. 완전히 자동화된 시스템에 의한 처분의 허용 요건. -/
abbrev automated (authorizedByStatute discretion : Prop) := authorizedByStatute ∧ ¬ discretion

/-- 제21조. 재량 있는 처분에서의 이익 형량과 범위 준수. -/
abbrev discretionTest (properBalance exceedsDiscretion : Prop) := properBalance ∧ ¬ exceedsDiscretion

/-- 제22조제1항 전단. 제재처분의 근거 법률에 명확히 규정할 네 사항. -/
abbrev statutorySanctionTerms (authority grounds kind upperLimit : Prop) :=
  authority ∧ grounds ∧ kind ∧ upperLimit

/-- 제23조제1항·제2항. 제1항에 열거된 제재처분에 대한 원칙과 네 가지 적용 제외.
제3항의 재처분과 제4항의 다른 법률상 기간은 별도이다. -/
abbrev fiveYearBar (fiveYearsElapsed fraud knewOrGrosslyNegligent obstructionCausedExpiry
    seriousRiskToSafetyLifeOrEnvironment : Prop) :=
  fiveYearsElapsed ∧ ¬ (fraud ∨ knewOrGrosslyNegligent ∨ obstructionCausedExpiry ∨
    seriousRiskToSafetyLifeOrEnvironment)

/-- 제23조제3항. 취소·철회 재결 또는 판결 확정 후 그 취지에 따른 새 처분의 기간(년). -/
def newSanctionYears (collegiate : Bool) := if collegiate then 2 else 1

/-- 제24조제2항. 관련 인허가 서류의 동시 제출과 별도 기한의 단서. -/
abbrev permitDocuments (together unavoidable bySeparateDeadline : Prop) :=
  together ∨ (unavoidable ∧ bySeparateDeadline)

/-- 제24조제4항. 절차 소요 기간을 제외한 원칙적 일수 및 기한 내 무응답의 효과. -/
def consultationDays : Nat := 20
abbrev deemedConsulted (deadlinePassed timelyOpinion : Prop) := deadlinePassed ∧ ¬ timelyOpinion

/-- 제25조. 협의된 사항 중 법률에 규정된 관련 인허가에 미치는 의제. -/
abbrev deemedPermit (principalGranted consulted specifiedInStatute : Prop) :=
  principalGranted ∧ consulted ∧ specifiedInStatute

/-- 제26조제1항. 관련 행정청의 관리·감독 의무. -/
abbrev oversightDuty (deemed mustOverseeAsDirectPermit : Prop) := deemed → mustOverseeAsDirectPermit

/-- 제27조제1항. 공법상 계약의 요건과 계약서 작성 의무. -/
abbrev publicContract (necessary lawful concluded clearWrittenTerms : Prop) :=
  concluded → necessary ∧ lawful ∧ clearWrittenTerms

/-- 제28조제1항. 과징금 부과 요건. -/
abbrev surcharge (breach statutoryBasis : Prop) := breach ∧ statutoryBasis

/-- 제29조. 과징금 납부기한 연기 또는 분할 납부 허용 사유. -/
abbrev paymentRelief (foundDifficultBecauseOfGround severeLoss businessCrisis financialHardship
    equivalentByDecree : Prop) :=
  foundDifficultBecauseOfGround ∧ (severeLoss ∨ businessCrisis ∨ financialHardship ∨ equivalentByDecree)

/-- 제30조제1항 각 호 외의 부분. 행정상 강제의 공통 한계. -/
abbrev coercionTest (necessary byStatute minimumOnly : Prop) := necessary ∧ byStatute ∧ minimumOnly

/-- 제31조제5항 단서. 의무 이행 후 새 이행강제금 부과의 중지와 기존 금액의 징수. -/
abbrev afterPerformance (performed stopNewCharges collectExisting : Prop) :=
  performed → stopNewCharges ∧ collectExisting

/-- 제32조제1항. 직접강제의 보충성 요건. -/
abbrev directCompulsion (alternativesCannotSecurePerformance alternativesImpossible : Prop) :=
  alternativesCannotSecurePerformance ∨ alternativesImpossible

/-- 제33조제1항. 즉시강제의 한계. -/
abbrev immediateCompulsion (noAlternative minimumOnly : Prop) := noAlternative ∧ minimumOnly

/-- 제34조. 법률상 수리가 명시된 신고의 효력 발생에 필요한 수리. -/
abbrev acceptanceRequired (explicit internalOnly effective accepted : Prop) :=
  explicit ∧ ¬ internalOnly ∧ effective → accepted

/-- 제35조제2항·제3항. 지방자치단체 외의 행정청이 사용료를 받는 기준. -/
abbrev useFee (useOfPublicFacilityOrProperty amountPublished criteriaPublished : Prop) :=
  useOfPublicFacilityOrProperty ∧ (amountPublished ∨ criteriaPublished)

/-- 제36조제1항·제2항. 적용 대상 이의신청의 기한 및 통지기간의 한 차례 연장. -/
def objectionDays : Nat := 30
def replyDays : Nat := 14
abbrev extendReply (unavoidable notifiedReason : Prop) (priorExtensions extraDays : Nat) :=
  unavoidable ∧ notifiedReason ∧ priorExtensions = 0 ∧ 0 < extraDays ∧ extraDays ≤ 10

/-- 제37조제3항. 사유를 안 날부터 60일 이내이며 처분일부터 5년이 지나지 않은 경우. -/
abbrev reviewInTime (daysFromKnowledge : Nat) (fiveYearsPassed : Prop) :=
  daysFromKnowledge ≤ 60 ∧ ¬ fiveYearsPassed

/-- 제37조제4항. 특별한 사정이 없는 재심사 통지의 원칙적 기한(일). -/
def reviewReplyDays (collegiate : Bool) := if collegiate then 180 else 90

/-- 제38조제1항. 행정의 입법활동에 관한 상위법 및 절차 준수. -/
abbrev legislativeActivity (constitutional respectsHigherLaw followsProcedure : Prop) :=
  constitutional ∧ respectsHigherLaw ∧ followsProcedure

/-- 제39조제1항. 대통령령으로 정하는 경우 정부의 법령 개선 의무. -/
abbrev improvementDuty (specifiedByDecree mustImprove : Prop) := specifiedByDecree → mustImprove

/-- 제40조제1항. 법령등의 내용에 의문이 있는 사람의 해석 요청. -/
abbrev requestInterpretation (questionAboutContent mayAskCompetentAuthority : Prop) :=
  questionAboutContent → mayAskCompetentAuthority

end KoreanLaw.Administrative
