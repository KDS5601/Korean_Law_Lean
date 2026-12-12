import KoreanLaw.Core

/-! 개인정보 보호법 -/

namespace KoreanLaw.PersonalInformation

/-- 제2조제1호. 개인정보의 범위. -/
abbrev personalData (livingIndividual directlyIdentifiable easilyCombinedToIdentify
    pseudonymizedUnderItemC : Prop) : Prop :=
  livingIndividual ∧ (directlyIdentifiable ∨ easilyCombinedToIdentify ∨ pseudonymizedUnderItemC)

/-- 제3조제1항. 수집의 원칙. -/
abbrev collectionPrinciple (clearPurpose minimumNecessary lawful legitimate : Prop) : Prop :=
  clearPurpose ∧ minimumNecessary ∧ lawful ∧ legitimate

/-- 제3조제2항·제3항. 목적에 맞는 처리와 정보의 품질. -/
abbrev processingPrinciple (appropriate withinPurpose accurate complete upToDate : Prop) : Prop :=
  appropriate ∧ withinPurpose ∧ accurate ∧ complete ∧ upToDate

/-- 제4조. 정보주체의 권리. -/
inductive SubjectRight where
  | information | consentChoice | confirmationAccessAndTransmission
  | suspensionCorrectionErasureAndDestruction | redress | refusalOrExplanationOfAutomatedDecision
  deriving Repr, DecidableEq

/-- 제7조의2제1항. 보호위원회 구성. -/
abbrev composition (members standing chairs viceChairs : Nat) : Prop :=
  members = 9 ∧ standing = 2 ∧ chairs = 1 ∧ viceChairs = 1

/-- 제7조의4. 위원의 임기와 연임 횟수. -/
def termYears : Nat := 3
abbrev consecutiveRenewals (count : Nat) : Prop := count ≤ 1
def successorTermYears : Nat := 3

/-- 제7조의10. 보호위원회 회의 소집·의안 제의·의결. -/
abbrev convene (chairFindsNecessary : Prop) (members requests : Nat) : Prop :=
  chairFindsNecessary ∨ (0 < members ∧ requests ≤ members ∧ members ≤ 4 * requests)
abbrev propose (byChair : Prop) (proposers : Nat) : Prop := byChair ∨ 2 ≤ proposers
abbrev resolution (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제7조의12제2항·제4항. 소위원회의 구성과 의결. -/
abbrev subcommitteeResolution (v : Vote) : Prop :=
  v.total = 3 ∧ v.present = v.total ∧ v.yes = v.present

/-- 제9조제1항. 기본계획 수립 주기. -/
def masterPlanIntervalYears : Nat := 3

/-- 제10조제1항. 중앙행정기관의 연간 시행계획. -/
abbrev annualPlan (basedOnMasterPlan submitted deliberated approved implemented : Prop) : Prop :=
  basedOnMasterPlan ∧ submitted ∧ deliberated ∧ approved ∧ implemented

/-- 제13조의2제1항. 개인정보 보호의 날. -/
def protectionDay : Nat × Nat := (9, 30)

/-- 제15조제1항. 수집과 수집 목적 범위 내 이용의 근거. -/
inductive CollectionGround where
  | consent | legalBasis | publicTask | contract | urgentInterest
  | legitimateInterest | publicSafety
  deriving Repr, DecidableEq
abbrev permittedGround (consent statutoryProvision necessaryForLegalDuty
    unavoidablePublicTask necessaryForContractOrRequestedSteps urgentVitalOrPropertyInterest
    legitimateInterestNecessary clearlyPrevails substantiallyRelated withinReasonableScope
    urgentPublicSafety : Prop) : Prop :=
  consent ∨ (statutoryProvision ∨ necessaryForLegalDuty) ∨ unavoidablePublicTask ∨
    necessaryForContractOrRequestedSteps ∨ urgentVitalOrPropertyInterest ∨
    (legitimateInterestNecessary ∧ clearlyPrevails ∧ substantiallyRelated ∧ withinReasonableScope) ∨
    urgentPublicSafety

/-- 제15조제2항. 수집·이용 동의 시 알릴 사항. -/
abbrev consentNotice (purpose fields retentionAndUsePeriod rightToRefuse
    disadvantageExists disadvantageExplained : Prop) : Prop :=
  purpose ∧ fields ∧ retentionAndUsePeriod ∧ rightToRefuse ∧
    (disadvantageExists → disadvantageExplained)

/-- 제16조제1항부터 제3항까지. 최소 수집과 선택정보 수집 거부. -/
abbrev minimumCollection (minimumNecessary consentBased refusalRightExplained
    denialDueToRefusal : Prop) : Prop :=
  minimumNecessary ∧ (consentBased → refusalRightExplained) ∧ ¬ denialDueToRefusal

/-- 제17조제1항. 제3자 제공 사유. -/
def purposeGround : CollectionGround → Bool
  | .legalBasis | .publicTask | .urgentInterest | .legitimateInterest | .publicSafety => true
  | .consent | .contract => false
abbrev thirdPartyProvision (consentToProvision withinPurpose : Prop)
    (ground : CollectionGround) : Prop :=
  consentToProvision ∨ (withinPurpose ∧ purposeGround ground = true)

/-- 제19조. 제공받은 목적 외 이용 및 제3자 제공 제한. -/
abbrev recipientRestriction (outsidePurpose furtherDisclosure separateConsent
    specialStatute : Prop) : Prop :=
  outsidePurpose ∨ furtherDisclosure → separateConsent ∨ specialStatute

/-- 제21조제1항·제2항. 지체 없는 파기와 복구·재생 방지. -/
abbrev mustDestroy (unnecessary statutoryRetention : Prop) : Prop :=
  unnecessary ∧ ¬ statutoryRetention
abbrev destruction (destroyedWithoutDelay recoverable reproducible : Prop) : Prop :=
  destroyedWithoutDelay ∧ ¬ recoverable ∧ ¬ reproducible

/-- 제22조의2제1항·제2항. 아동의 법정대리인 동의와 확인. -/
abbrev guardianRequirement (age : Nat) (consentRequired guardianConsent verified : Prop) : Prop :=
  age < 14 ∧ consentRequired → guardianConsent ∧ verified
abbrev collectForGuardianConsent (minimumNecessary specifiedByDecree : Prop) : Prop :=
  minimumNecessary ∧ specifiedByDecree

/-- 제23조제1항. 민감정보 처리의 예외. -/
abbrev sensitiveData (notice separateConsent requiredOrPermittedByLaw : Prop) : Prop :=
  (notice ∧ separateConsent) ∨ requiredOrPermittedByLaw

/-- 제24조제1항. 고유식별정보 처리의 예외. -/
abbrev uniqueIdentifiers (notice separateConsent specificallyRequiredOrPermitted : Prop) : Prop :=
  (notice ∧ separateConsent) ∨ specificallyRequiredOrPermitted

/-- 제28조의2제2항. 가명정보의 제3자 제공 시 식별 가능 정보 포함 금지. -/
abbrev pseudonymousDisclosure (providedToThirdParty containsIdentifyingInformation : Prop) : Prop :=
  providedToThirdParty → ¬ containsIdentifyingInformation

/-- 제28조의5제1항·제2항. 재식별 목적 금지와 식별 가능 정보가 생성된 때의 조치. -/
abbrev pseudonymousProcessing (reidentificationPurpose identifiableDataCreated
    stoppedImmediately retrievedAndDestroyedWithoutDelay : Prop) : Prop :=
  ¬ reidentificationPurpose ∧
    (identifiableDataCreated → stoppedImmediately ∧ retrievedAndDestroyedWithoutDelay)

/-- 제29조. 안전성 확보에 필요한 조치의 종류. -/
abbrev safeguards (technical administrative physical : Prop) : Prop :=
  technical ∧ administrative ∧ physical

/-- 제37조의2제1항. 자동화된 결정에 대한 거부권. -/
abbrev mayRejectAutomatedDecision (fullyAutomatedUsingPersonalData
    administrativeAutomaticDisposition significantImpact : Prop) (ground : CollectionGround) : Prop :=
  fullyAutomatedUsingPersonalData ∧ ¬ administrativeAutomaticDisposition ∧ significantImpact ∧
    ground ≠ .consent ∧ ground ≠ .legalBasis ∧ ground ≠ .contract

end KoreanLaw.PersonalInformation
