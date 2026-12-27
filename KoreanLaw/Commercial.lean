import KoreanLaw.Declaration
import KoreanLaw.Core
import KoreanLaw.Civil

/-! 상법. 규정의 적용 순위와 의결권 계산. -/

namespace KoreanLaw.Commercial

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제169조. 정의 선언. -/
def «정의».«회사» : LegalTerm .commercial :=
  ⟨"회사", "제169조", "이 법에서 “회사”란 상행위나 그 밖의 영리를 목적으로 하여 설립한 법인을 말한다."⟩

/-- 제415조의2제1항. 설치 선언. -/
def «설치».«감사위원회_제415조의2제1항» : Institution .commercial :=
  ⟨"감사위원회", "제415조의2제1항", .optional, "회사는 정관이 정한 바에 따라 감사에 갈음하여 제393조의2의 규정에 의한 위원회로서 감사위원회를 설치할 수 있다. 감사위원회를 설치한 경우에는 감사를 둘 수 없다."⟩

/-- 제542조의6제9항. 정의 선언. -/
def «정의».«주식을 보유한 자» : LegalTerm .commercial :=
  ⟨"주식을 보유한 자", "제542조의6제9항", "제1항부터 제6항까지 및 제542조의7제2항에서 “주식을 보유한 자”란 주식을 소유한 자, 주주권 행사에 관한 위임을 받은 자, 2명 이상 주주의 주주권을 공동으로 행사하는 자를 말한다."⟩

/-- 제542조의8제4항. 설치 선언. -/
def «설치».«독립이사 후보추천위원회» : Institution .commercial :=
  ⟨"독립이사 후보추천위원회", "제542조의8제4항", .required, "제1항 단서의 상장회사는 독립이사 후보를 추천하기 위하여 제393조의2의 위원회(이하 이 조에서 “독립이사 후보추천위원회”라 한다)를 설치하여야 한다. 이 경우 독립이사 후보추천위원회는 독립이사가 총위원의 과반수가 되도록 구성하여야 한다."⟩

/-- 제542조의11제1항. 설치 선언. -/
def «설치».«감사위원회_제542조의11제1항» : Institution .commercial :=
  ⟨"감사위원회", "제542조의11제1항", .required, "자산 규모 등을 고려하여 대통령령으로 정하는 상장회사는 감사위원회를 설치하여야 한다."⟩

/-- 제740조. 정의 선언. -/
def «정의».«선박» : LegalTerm .commercial :=
  ⟨"선박", "제740조", "이 법에서 “선박”이란 상행위나 그 밖의 영리를 목적으로 항해에 사용하는 선박을 말한다."⟩

/-- 제775조제4항. 정의 선언. -/
def «정의».«구조자» : LegalTerm .commercial :=
  ⟨"구조자", "제775조제4항", "제1항에서 “구조자”란 구조활동에 직접 관련된 용역을 제공한 자를 말하며, “구조활동”이란 해난구조 시의 구조활동은 물론 침몰ㆍ난파ㆍ좌초ㆍ유기, 그 밖의 해양사고를 당한 선박 및 그 선박 안에 있거나 있었던 적하와 그 밖의 물건의 인양ㆍ제거ㆍ파괴 또는 무해조치 및 이와 관련된 손해를 방지 또는 경감하기 위한 모든 조치를 말한다."⟩

/-- 제775조제4항. 정의 선언. -/
def «정의».«구조활동» : LegalTerm .commercial :=
  ⟨"구조활동", "제775조제4항", "제1항에서 “구조자”란 구조활동에 직접 관련된 용역을 제공한 자를 말하며, “구조활동”이란 해난구조 시의 구조활동은 물론 침몰ㆍ난파ㆍ좌초ㆍ유기, 그 밖의 해양사고를 당한 선박 및 그 선박 안에 있거나 있었던 적하와 그 밖의 물건의 인양ㆍ제거ㆍ파괴 또는 무해조치 및 이와 관련된 손해를 방지 또는 경감하기 위한 모든 조치를 말한다."⟩

/-- 제876조제2항. 정의 선언. -/
def «정의».«선박의 충돌» : LegalTerm .commercial :=
  ⟨"선박의 충돌", "제876조제2항", "이 절에서 “선박의 충돌”이란 2척 이상의 선박이 그 운용상 작위 또는 부작위로 선박 상호 간에 다른 선박 또는 선박 내에 있는 사람 또는 물건에 손해를 생기게 하는 것을 말하며, 직접적인 접촉의 유무를 묻지 아니한다."⟩

/-- 제885조제2항. 정의 선언. -/
def «정의».«비용» : LegalTerm .commercial :=
  ⟨"비용", "제885조제2항", "제1항에서 “비용”이란 구조작업에 실제로 지출한 합리적인 비용 및 사용된 장비와 인원에 대한 정당한 보수를 말한다."⟩

/-- 제896조. 정의 선언. -/
def «정의».«항공기» : LegalTerm .commercial :=
  ⟨"항공기", "제896조", "이 법에서 “항공기”란 상행위나 그 밖의 영리를 목적으로 운항에 사용하는 항공기를 말한다. 다만, 대통령령으로 정하는 초경량 비행장치(超輕量 飛行裝置)는 제외한다."⟩

/-- 제930조제2항. 정의 선언. -/
def «정의».«항공기 운항자» : LegalTerm .commercial :=
  ⟨"항공기 운항자", "제930조제2항", "이 편에서 “항공기 운항자”란 사고 발생 당시 항공기를 사용하는 자를 말한다. 다만, 항공기의 운항을 지배하는 자(이하 “운항지배자”라 한다)가 타인에게 항공기를 사용하게 한 경우에는 운항지배자를 항공기 운항자로 본다."⟩

/-- 제930조제4항. 정의 선언. -/
def «정의».«비행 중» : LegalTerm .commercial :=
  ⟨"비행 중", "제930조제4항", "제1항에서 “비행 중”이란 이륙을 목적으로 항공기에 동력이 켜지는 때부터 착륙이 끝나는 때까지를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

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

/-- 제64조. 민법 제162조제1항과의 관계. 상행위로 인한 채권에만 상사시효를 적용한다.
상법 내 별도 규정이 없고, 다른 단기시효는 정수 연 단위인 경우다. -/
def limitationYears (commercialClaim : Bool) (shorter : Option Nat) : Nat :=
  if commercialClaim then claimYears shorter
  else min Civil.claimYears (shorter.getD Civil.claimYears)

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
