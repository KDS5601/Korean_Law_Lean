import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 민법. 개별 취소 사유와 취소권 행사, 무효의 효과를 서로 구분한다. -/

namespace KoreanLaw.Civil

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제98조. 정의 선언. -/
def «정의».«물건» : LegalTerm .civil :=
  ⟨"물건", "제98조", "본법에서 물건이라 함은 유체물 및 전기 기타 관리할 수 있는 자연력을 말한다."⟩

/-- 제767조. 정의 선언. -/
def «정의».«친족» : LegalTerm .civil :=
  ⟨"친족", "제767조", "배우자, 혈족 및 인척을 친족으로 한다."⟩

/-- 제768조. 정의 선언. -/
def «정의».«직계혈족» : LegalTerm .civil :=
  ⟨"직계혈족", "제768조", "자기의 직계존속과 직계비속을 직계혈족이라 하고 자기의 형제자매와 형제자매의 직계비속, 직계존속의 형제자매 및 그 형제자매의 직계비속을 방계혈족이라 한다."⟩

/-- 제768조. 정의 선언. -/
def «정의».«방계혈족» : LegalTerm .civil :=
  ⟨"방계혈족", "제768조", "자기의 직계존속과 직계비속을 직계혈족이라 하고 자기의 형제자매와 형제자매의 직계비속, 직계존속의 형제자매 및 그 형제자매의 직계비속을 방계혈족이라 한다."⟩

-- 법정 용어와 설치기관 선언 끝

inductive Source where
  | statute | custom | reason
  deriving Repr, DecidableEq

/-- 제1조. 해당 사안에 적용 가능한 규정·관습법의 존재를 입력받는다. -/
def source (statute custom : Bool) : Source :=
  if statute then .statute else if custom then .custom else .reason

/-- 제2조. 권리 행사 및 의무 이행의 신의성실과 권리남용 금지. -/
abbrev goodFaithTest (faithful abuse : Prop) := faithful ∧ ¬ abuse

/-- 제3조. 사람의 생존 기간 중 권리와 의무의 주체가 된다. -/
def legalPersonality {Person : Type} (alive canHoldRightsAndDuties : Person → Prop) :=
  ∀ p, alive p → canHoldRightsAndDuties p

/-- 제4조. 만 나이 기준. -/
abbrev ageOfMajority (age : Nat) := 19 ≤ age

/-- 제5조제1항. 미성년자의 법률행위 중 동의가 필요한 경우. -/
abbrev consentRequired (onlyAcquiresRight onlyReleasedFromDuty : Prop) :=
  ¬ (onlyAcquiresRight ∨ onlyReleasedFromDuty)

/-- 제5조제2항. 제1항을 위반한 경우의 취소 사유. -/
abbrev minorityGround (requiresConsent consent : Prop) := requiresConsent ∧ ¬ consent

/-- 제6조. 법정대리인의 허락 범위 내 재산의 처분. -/
abbrev mayDispose (permission withinScope : Prop) := permission ∧ withinScope

/-- 제7조. 동의 또는 처분 허락이 있고 법률행위를 하기 전인 경우. -/
abbrev mayRevokePermission (permission actDone : Prop) := permission ∧ ¬ actDone

/-- 제8조제1항. 특정 영업에 한정된 성년자와 동일한 행위능력. -/
abbrev businessCapacity (permittedBusiness actWithinBusiness : Prop) :=
  permittedBusiness ∧ actWithinBusiness

/-- 제8조제2항. 영업 허락의 취소·제한을 선의의 제삼자에게 대항할 수 없다. -/
abbrev businessLimitBar (revokedOrRestricted goodFaithThirdParty : Prop) :=
  revokedOrRestricted ∧ goodFaithThirdParty

/-- 제10조제2항·제4항에서 정한 성년후견인의 취소 제한 사유. -/
abbrev guardianBarred (courtException dailyNecessity excessivePrice : Prop) :=
  courtException ∨ (dailyNecessity ∧ ¬ excessivePrice)

inductive SilenceEffect where
  | deemedRatified | deemedCancelled | noInference
  deriving Repr, DecidableEq

/-- 제15조. 올바른 상대방에 대한 촉구 후 기간이 지났다고 가정한다.
특별절차가 필요한 경우에는 그 절차를 밟은 확답의 기한 내 발송 여부를 입력한다. -/
def silence (months : Nat) (specialProcedure timelyReply : Bool) : SilenceEffect :=
  if months < 1 || timelyReply then .noInference
  else if specialProcedure then .deemedCancelled else .deemedRatified

/-- 제16조. 계약의 철회에는 상대방의 인식에 따른 제한이 있다. -/
abbrev withdrawContract (ratified knewAtContract : Prop) := ¬ ratified ∧ ¬ knewAtContract
abbrev rejectUnilateral (ratified : Prop) := ¬ ratified

/-- 제17조. 제한능력자의 속임수로 상대방이 실제로 믿은 경우의 취소 제한. -/
abbrev deceptionBar (inducedCapacityBelief minorOrLimitedWard inducedConsentBelief : Prop) :=
  inducedCapacityBelief ∨ (minorOrLimitedWard ∧ inducedConsentBelief)

/-- 제103조. 선량한 풍속 기타 사회질서 위반에 따른 무효 사유. -/
abbrev publicOrderVoid (goodMoralsBreached socialOrderBreached : Prop) :=
  goodMoralsBreached ∨ socialOrderBreached

/-- 제104조. 궁박·경솔·무경험과 현저한 불공정 사이의 인과관계도 필요하다. -/
abbrev unfairActVoid (manifestlyUnfair dueToDistressRashnessOrInexperience : Prop) :=
  manifestlyUnfair ∧ dueToDistressRashnessOrInexperience

/-- 제107조제1항. 비진의표시의 무효 사유. -/
abbrev declarationVoid (knowinglyInsincere otherKnewOrCouldKnow : Prop) :=
  knowinglyInsincere ∧ otherKnewOrCouldKnow

/-- 제107조제2항. 비진의표시의 무효와 선의의 제삼자. -/
abbrev insincerityBar (voidDeclaration goodFaithThirdParty : Prop) := voidDeclaration ∧ goodFaithThirdParty

/-- 제108조제1항. 통정허위표시의 무효 사유. -/
abbrev shamVoid (collusion falseDeclaration : Prop) := collusion ∧ falseDeclaration

/-- 제108조제2항. 허위표시의 무효와 선의의 제삼자. -/
abbrev shamBar (voidSham goodFaithThirdParty : Prop) := voidSham ∧ goodFaithThirdParty

/-- 제109조. 중요 부분의 착오 및 표의자의 중과실. -/
abbrev mistakeGround (materialMistake grossNegligence : Prop) := materialMistake ∧ ¬ grossNegligence

/-- 제109조제2항. 착오에 따른 취소와 선의의 제삼자. -/
abbrev mistakeBar (cancelledForMistake goodFaithThirdParty : Prop) := cancelledForMistake ∧ goodFaithThirdParty

/-- 제110조. 제삼자의 사기·강박과 상대방 있는 의사표시가 겹칠 때 지식 요건이 추가된다. -/
abbrev fraudOrDuressGround (causedByFraudOrDuress thirdParty addressed knewOrCouldKnow : Prop) :=
  causedByFraudOrDuress ∧ (thirdParty ∧ addressed → knewOrCouldKnow)

/-- 제110조제3항. 사기·강박으로 인한 취소와 선의의 제삼자. -/
abbrev fraudBar (cancelledForFraudOrDuress goodFaithThirdParty : Prop) :=
  cancelledForFraudOrDuress ∧ goodFaithThirdParty

/-- 제111조. 상대방 있는 의사표시의 도달 시점. 발송 후 사망·제한능력은 입력할 필요가 없다. -/
abbrev hasArrived (arrival : Option Nat) (now : Nat) :=
  ∃ time, arrival = some time ∧ time ≤ now

/-- 제130조. 무권대리 계약에서 본인에 대한 효력 부정 사유. 표현대리 등은 제외한다. -/
abbrev noEffectOnPrincipal (unauthorized ratified : Prop) := unauthorized ∧ ¬ ratified

/-- 제139조. 당사자가 무효를 알고 한 추인은 새로운 법률행위로 본다. -/
abbrev deemedNewAct (voidAct knewVoid ratified : Prop) := voidAct ∧ knewVoid ∧ ratified

/-- 제141조. 취소의 소급효 및 제한능력자의 현존이익 한도. -/
def cancellationEffects (cancelled voidFromStart limitedCapacity : Prop)
    (repayment remainingBenefit : Nat) :=
  cancelled → voidFromStart ∧ (limitedCapacity → repayment ≤ remainingBenefit)

/-- 제143조제1항. 추인 후의 취소 금지. -/
abbrev ratificationBar (ratified cancellationPermitted : Prop) := ratified → ¬ cancellationPermitted

/-- 제105조. 선량한 풍속 기타 사회질서에 관계없는 규정과 다른 의사를 표시한 때. -/
abbrev partyAutonomy (unrelatedToPublicOrder differentIntention followsIntention : Prop) :=
  unrelatedToPublicOrder ∧ differentIntention → followsIntention

/-- 제146조. 추인 가능일부터 3년과 행위일부터 10년의 기한을 모두 적용한다.
두 말일은 각각의 기산점에서 달력 계산을 마친 절대 일자이다. -/
abbrev cancellationWindow (today threeYearEnd tenYearEnd : Nat) :=
  today ≤ threeYearEnd ∧ today ≤ tenYearEnd

/-- 제155조. 기간 계산의 일반 규정이 적용될 조건. -/
abbrev periodDefault (differentLaw courtOrder legalAct : Prop) :=
  ¬ (differentLaw ∨ courtOrder ∨ legalAct)

/-- 제157조. 일·주·월·연 단위 기간은 오전 영시부터 시작하는 때에만 초일을 산입한다. -/
abbrev firstDay (midnight includeFirst : Prop) := includeFirst ↔ midnight

/-- 제158조. 출생일을 산입하여 계산된 만 개월 수를 받아 연수로 표시한다. -/
def ageYears (completedMonths : Nat) := completedMonths / 12
abbrev mayDisplayMonths (completedMonths : Nat) := completedMonths < 12

/-- 제159조. 기간 말일 종료 시 만료. -/
abbrev expiry (atEndOfLastDay expired : Prop) := atEndOfLastDay → expired

/-- 제161조. 말일이 토요일 또는 공휴일인 경우 익일 만료. -/
abbrev holidayExtension (saturday publicHoliday expiresNextDay : Prop) :=
  saturday ∨ publicHoliday → expiresNextDay

/-- 제162조. 특별 소멸시효·중단·정지 등을 배제한 기본 연수. -/
def claimYears : Nat := 10
def otherPropertyYears : Nat := 20

/-- 제379조. 다른 법률·약정이 없는 이자부 채권의 연이율(%). -/
def defaultInterestPercent : Nat := 5

/-- 제750조. 불법행위에 따른 손해배상책임의 요건. -/
abbrev tortTest (intent negligence unlawful damageToAnother causation : Prop) :=
  (intent ∨ negligence) ∧ unlawful ∧ damageToAnother ∧ causation

/-- 제753조. 미성년자의 손해배상책임 배제 요건. -/
abbrev minorTortExemption (minor damageToAnother discernment : Prop) :=
  minor ∧ damageToAnother ∧ ¬ discernment

/-- 제807조. 혼인의 연령 요건만 판단한다. -/
abbrev marriageAge (age : Nat) := 18 ≤ age

/-- 제826조의2. 혼인 가능 연령과 실제 유효한 혼인에 따른 성년의제를 구별한다. -/
abbrev treatedAsAdult (age : Nat) (marriageEffective : Prop) :=
  ageOfMajority age ∨ marriageEffective

end KoreanLaw.Civil
