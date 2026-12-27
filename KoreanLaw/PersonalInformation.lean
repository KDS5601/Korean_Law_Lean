import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 개인정보 보호법 -/

namespace KoreanLaw.PersonalInformation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«개인정보» : LegalTerm .personalInformation :=
  ⟨"개인정보", "제2조제1호", "“개인정보”란 살아 있는 개인에 관한 정보로서 다음 각 목의 어느 하나에 해당하는 정보를 말한다.\n가. 성명, 주민등록번호 및 영상 등을 통하여 개인을 알아볼 수 있는 정보\n나. 해당 정보만으로는 특정 개인을 알아볼 수 없더라도 다른 정보와 쉽게 결합하여 알아볼 수 있는 정보. 이 경우 쉽게 결합할 수 있는지 여부는 다른 정보의 입수 가능성 등 개인을 알아보는 데 소요되는 시간, 비용, 기술 등을 합리적으로 고려하여야 한다.\n다. 가목 또는 나목을 제1호의2에 따라 가명처리함으로써 원래의 상태로 복원하기 위한 추가 정보의 사용ㆍ결합 없이는 특정 개인을 알아볼 수 없는 정보(이하 “가명정보”라 한다)"⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«가명처리» : LegalTerm .personalInformation :=
  ⟨"가명처리", "제2조제1호의2", "“가명처리”란 개인정보의 일부를 삭제하거나 일부 또는 전부를 대체하는 등의 방법으로 추가 정보가 없이는 특정 개인을 알아볼 수 없도록 처리하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«처리» : LegalTerm .personalInformation :=
  ⟨"처리", "제2조제2호", "“처리”란 개인정보의 수집, 생성, 연계, 연동, 기록, 저장, 보유, 가공, 편집, 검색, 출력, 정정(訂正), 복구, 이용, 제공, 공개, 파기(破棄), 그 밖에 이와 유사한 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«정보주체» : LegalTerm .personalInformation :=
  ⟨"정보주체", "제2조제3호", "“정보주체”란 처리되는 정보에 의하여 알아볼 수 있는 사람으로서 그 정보의 주체가 되는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«개인정보파일» : LegalTerm .personalInformation :=
  ⟨"개인정보파일", "제2조제4호", "“개인정보파일”이란 개인정보를 쉽게 검색할 수 있도록 일정한 규칙에 따라 체계적으로 배열하거나 구성한 개인정보의 집합물(集合物)을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«개인정보처리자» : LegalTerm .personalInformation :=
  ⟨"개인정보처리자", "제2조제5호", "“개인정보처리자”란 업무를 목적으로 개인정보파일을 운용하기 위하여 스스로 또는 다른 사람을 통하여 개인정보를 처리하는 공공기관, 법인, 단체 및 개인 등을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .personalInformation :=
  ⟨"공공기관", "제2조제6호", "“공공기관”이란 다음 각 목의 기관을 말한다.\n가. 국회, 법원, 헌법재판소, 중앙선거관리위원회의 행정사무를 처리하는 기관, 중앙행정기관(대통령 소속 기관과 국무총리 소속 기관을 포함한다) 및 그 소속 기관, 지방자치단체\n나. 그 밖의 국가기관 및 공공단체 중 대통령령으로 정하는 기관"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«고정형 영상정보처리기기» : LegalTerm .personalInformation :=
  ⟨"고정형 영상정보처리기기", "제2조제7호", "“고정형 영상정보처리기기”란 일정한 공간에 설치되어 지속적 또는 주기적으로 사람 또는 사물의 영상 등을 촬영하거나 이를 유ㆍ무선망을 통하여 전송하는 장치로서 대통령령으로 정하는 장치를 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«이동형 영상정보처리기기» : LegalTerm .personalInformation :=
  ⟨"이동형 영상정보처리기기", "제2조제7호의2", "“이동형 영상정보처리기기”란 사람이 신체에 착용 또는 휴대하거나 이동 가능한 물체에 부착 또는 거치(据置)하여 사람 또는 사물의 영상 등을 촬영하거나 이를 유ㆍ무선망을 통하여 전송하는 장치로서 대통령령으로 정하는 장치를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«과학적 연구» : LegalTerm .personalInformation :=
  ⟨"과학적 연구", "제2조제8호", "“과학적 연구”란 기술의 개발과 실증, 기초연구, 응용연구 및 민간 투자 연구 등 과학적 방법을 적용하는 연구를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«인공지능기술» : LegalTerm .personalInformation :=
  ⟨"인공지능기술", "제2조제9호", "“인공지능기술”이란 「인공지능 발전과 신뢰 기반 조성 등에 관한 기본법」 제2조제3호에 따른 인공지능기술을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«개인정보 보호위원회» : Institution .personalInformation :=
  ⟨"개인정보 보호위원회", "제7조제1항", .required, "개인정보 보호에 관한 사무를 독립적으로 수행하기 위하여 국무총리 소속으로 개인정보 보호위원회(이하 “보호위원회”라 한다)를 둔다."⟩

/-- 제7조의12제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .personalInformation :=
  ⟨"소위원회", "제7조의12제1항", .optional, "보호위원회는 효율적인 업무 수행을 위하여 개인정보 침해 정도가 경미하거나 유사ㆍ반복되는 사항 등을 심의ㆍ의결할 소위원회를 둘 수 있다."⟩

/-- 제40조제1항. 설치 선언. -/
def «설치».«분쟁조정위원회» : Institution .personalInformation :=
  ⟨"분쟁조정위원회", "제40조제1항", .required, "개인정보에 관한 분쟁의 조정(調停)을 위하여 개인정보 분쟁조정위원회(이하 “분쟁조정위원회”라 한다)를 둔다."⟩

/-- 제62조제2항. 설치 선언. -/
def «설치».«신고센터» : Institution .personalInformation :=
  ⟨"신고센터", "제62조제2항", .required, "보호위원회는 제1항에 따른 신고의 접수ㆍ처리 등에 관한 업무를 효율적으로 수행하기 위하여 대통령령으로 정하는 바에 따라 전문기관을 지정할 수 있다. 이 경우 전문기관은 개인정보침해 신고센터(이하 “신고센터”라 한다)를 설치ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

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
