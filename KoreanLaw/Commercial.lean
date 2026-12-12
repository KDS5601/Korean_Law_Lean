import KoreanLaw.Core

/-! 상법. 규정의 적용 순위와 의결권 계산. -/

namespace KoreanLaw.Commercial

inductive Source where
  | commercialAct | tradeCustom | civilAct
  deriving Repr, DecidableEq

/-- 제1조. 민법의 규정에 이르는 경로. -/
def source (statute custom : Bool) : Source :=
  if statute then .commercialAct else if custom then .tradeCustom else .civilAct

/-- 제2조. 공법인의 상행위에 관한 다른 규정의 유보. -/
abbrev publicEntityTrade (commercialAct specialRule : Prop) := commercialAct ∧ ¬ specialRule

/-- 제3조. 당사자 중 한 사람에게 상행위이면 모두에게 적용한다. -/
def oneSidedTrade {Party : Type} (commercial applies : Party → Prop) :=
  (∃ p, commercial p) → ∀ p, applies p

/-- 제4조. 자기 명의로 상행위를 하는 자. -/
abbrev merchant (ownName commercialAct : Prop) := ownName ∧ commercialAct

/-- 제5조. 점포 등 설비에 의한 상인적 영업 또는 회사. -/
abbrev deemedMerchant (commercialOperationWithFacility company : Prop) :=
  commercialOperationWithFacility ∨ company

/-- 제6조. 허락을 받아 영업하는 미성년자의 등기 의무. -/
abbrev minorRegistration (minor permitted conductingBusiness : Prop) :=
  minor ∧ permitted ∧ conductingBusiness

/-- 제7조. 허락을 받아 무한책임사원이 된 미성년자의 해당 자격에 따른 행위. -/
abbrev deemedCapable (permittedUnlimitedPartner asPartner : Prop) :=
  permittedUnlimitedPartner ∧ asPartner

/-- 제8조제2항. 법정대리인의 대리권 제한을 대항할 수 없는 경우. -/
abbrev authorityLimitBar (representativeBusiness goodFaithThirdParty : Prop) :=
  representativeBusiness ∧ goodFaithThirdParty

/-- 제9조. 소상인에 대한 적용 제외 사항. -/
inductive PettyMerchantExclusion where
  | manager | tradeName | accountingBooks | commercialRegistration
  deriving Repr, DecidableEq

/-- 제46조. 열거한 유형에 속하는지와 단서의 임금 목적 제조·노무인지를 입력한다. -/
abbrev basicTransaction (business listedType solelyWageLabor : Prop) :=
  business ∧ listedType ∧ ¬ solelyWageLabor

/-- 제47조. 상인의 영업 목적 추정이 번복되지 않은 경우의 보조적 상행위 경로. -/
abbrev presumedAuxiliary (isMerchant presumptionRebutted : Prop) :=
  isMerchant ∧ ¬ presumptionRebutted

/-- 제54조. 상행위로 인한 채무의 법정 연이율(%). -/
def defaultInterestPercent : Nat := 6

/-- 제64조. 상법에 다른 규정이 없을 때 다른 법령에 더 짧은 시효가 있으면 이를 적용한다.
정수 연 단위로 비교할 수 있는 기간으로 한정한다. -/
def claimYears (other : Option Nat) : Nat := min 5 (other.getD 5)

/-- 제368조제1항. 상법·정관에 다른 정함이 없는 보통결의. -/
abbrev ordinary (v : Vote) :=
  v.valid ∧ majority v.yes v.present ∧ v.total ≤ 4 * v.yes

/-- 제368조제2항·제3항. 대리행사 시 서면 요건과 특별이해관계인의 제한. -/
abbrev proxyVoteTest (writtenAuthoritySubmitted specialInterest : Prop) :=
  writtenAuthoritySubmitted ∧ ¬ specialInterest

/-- 제371조. 발행주식총수와 출석 의결권 수에 대한 공제 항목을 구별한다.
출석 의결권 입력에서는 원래 의결권이 없는 주식을 이미 제외한다. -/
def countedVote (issued nonVoting represented disqualified yes : Nat) : Option Vote := do
  guard (nonVoting ≤ issued && represented ≤ issued - nonVoting)
  guard (disqualified ≤ represented && yes ≤ represented - disqualified)
  return ⟨issued - nonVoting, represented - disqualified, yes⟩

/-- 제383조제1항. 자본금 10억원 미만일 때만 이사를 1명 또는 2명 둘 수 있다. -/
abbrev directorCount (capitalWon count : Nat) :=
  3 ≤ count ∨ (capitalWon < 1000000000 ∧ (count = 1 ∨ count = 2))

/-- 제391조제1항. 정관상 가중 요건과 이해관계에 따른 제외가 없는 기본 이사회 결의. -/
abbrev board (v : Vote) := v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제434조. 정관 변경의 특별결의. -/
abbrev amendment (v : Vote) :=
  v.valid ∧ twoThirds v.yes v.present ∧ v.total ≤ 3 * v.yes

end KoreanLaw.Commercial
