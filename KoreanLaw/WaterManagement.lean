import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 물관리기본법 -/

namespace KoreanLaw.WaterManagement

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«물순환» : LegalTerm .waterManagement :=
  ⟨"물순환", "제3조제1호", "“물순환”이란 강수(降水)가 지표수(地表水)와 지하수(地下水)로 되어 하천ㆍ호수ㆍ늪ㆍ바다 등으로 흐르거나 저장되었다가 증발하여 다시 강수로 되는 연속된 흐름을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«물관리» : LegalTerm .waterManagement :=
  ⟨"물관리", "제3조제2호", "“물관리”란 모든 사람과 생명체가 물을 자연환경의 구성요소 및 사회ㆍ경제 활동의 필요요소이자 자원으로서 보전하고 경제적으로 이용하며, 가뭄ㆍ홍수로 인한 재해를 줄이거나 예방하는 일을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«수자원» : LegalTerm .waterManagement :=
  ⟨"수자원", "제3조제3호", "“수자원”이란 인간의 생활이나 경제활동 및 자연환경 유지 등을 하는 데 이용할 수 있는 자원으로서의 물을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«유역» : LegalTerm .waterManagement :=
  ⟨"유역", "제3조제4호", "“유역”이란 분수령(分水嶺)을 경계로 하여 하천 등이 모이는 일정한 구역을 말한다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«국가물관리위원회» : Institution .waterManagement :=
  ⟨"국가물관리위원회", "제20조제1항", .required, "물관리에 관한 중요 사항을 심의ㆍ의결하기 위하여 대통령 소속으로 국가물관리위원회를 두고, 국가물관리위원회에 유역별로 유역물관리위원회를 둔다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«유역물관리위원회» : Institution .waterManagement :=
  ⟨"유역물관리위원회", "제20조제1항", .required, "물관리에 관한 중요 사항을 심의ㆍ의결하기 위하여 대통령 소속으로 국가물관리위원회를 두고, 국가물관리위원회에 유역별로 유역물관리위원회를 둔다."⟩

/-- 제26조제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .waterManagement :=
  ⟨"분과위원회", "제26조제4항", .optional, "물관리위원회의 효율적인 운영을 위하여 분과위원회를 둘 수 있다."⟩

/-- 제36조의2제1항. 설치 선언. -/
def «설치».«유네스코 물안보국제연구교육센터» : Institution .waterManagement :=
  ⟨"유네스코 물안보국제연구교육센터", "제36조의2제1항", .required, "「국제연합교육과학문화기구(유네스코) 후원 물 안보 및 지속가능 수자원 관리 국제센터(카테고리 2) 설립에 관한 대한민국 정부와 유네스코 간의 협정」의 이행을 장려하고, 세계 물 안보 및 지속가능한 물 관리를 증진하기 위하여 유네스코 물안보국제연구교육센터(이하 “물안보국제연구교육센터”라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 물 이용과 재해로부터의 보호 및 건강한 물환경에 대한 권리. -/
abbrev waterRights (stableSupply suitableQuality disasterProtection healthyEnvironment : Prop) : Prop :=
  stableSupply ∧ suitableQuality ∧ disasterProtection ∧ healthyEnvironment

/-- 제4조제2항. 지속가능한 물순환 노력 및 시책 협조. -/
abbrev duties (sustainabilityEffort cooperatesWithState cooperatesWithLocalGov : Prop) : Prop :=
  sustainabilityEffort ∧ cooperatesWithState ∧ cooperatesWithLocalGov

/-- 제8조. 물 이용의 공공성. -/
abbrev use (infringesPublicInterest hindersWaterPolicy minimizesImpact : Prop) : Prop :=
  ¬infringesPublicInterest ∧ ¬hindersWaterPolicy ∧ minimizesImpact

/-- 제9조. 생태계와 인간의 활동에 필요한 물의 기능 유지. -/
abbrev cycle (state localGov ecosystemFunction humanActivityFunction : Prop) : Prop :=
  (state ∨ localGov) → ecosystemFunction ∧ humanActivityFunction

/-- 제11조. 유역 단위 관리 원칙과 유역 간 조화ㆍ균형. -/
abbrev basins (basinManagementPrinciple harmony balance : Prop) : Prop :=
  basinManagementPrinciple ∧ harmony ∧ balance

/-- 제12조제1항. 물순환 과정에 있는 물의 균형. -/
abbrev integratedManagement (state localGov balancesAllFormsOfWater : Prop) : Prop :=
  (state ∨ localGov) → balancesAllFormsOfWater

/-- 제13조. 물관리 정책 시행 시 유역 전체의 고려와 연대. -/
abbrev cooperation (state localGov implementsPolicy entireBasinConsidered harmsOtherRegions interregionalSolidarity : Prop) : Prop :=
  (state ∨ localGov) ∧ implementsPolicy →
    entireBasinConsidered ∧ ¬harmsOtherRegions ∧ interregionalSolidarity

/-- 제14조. 물의 합리적ㆍ공평한 배분과 생태계 고려. -/
abbrev allocation (state localGov reasonable equitable considersEcosystems : Prop) : Prop :=
  (state ∨ localGov) → reasonable ∧ equitable ∧ considersEcosystems

/-- 제17조제1항. 물 사용자 비용 부담 원칙의 적용 조건. -/
abbrev costPrinciple (waterUser specialCircumstanceHere specialCircumstanceElsewhere bearsAll bearsPart : Prop) : Prop :=
  waterUser ∧ ¬(specialCircumstanceHere ∨ specialCircumstanceElsewhere) → bearsAll ∨ bearsPart

/-- 제18조. 기후변화 취약성 최소화와 대응책. -/
abbrev climate (state localGov minimizesVulnerability responseMeasures : Prop) : Prop :=
  (state ∨ localGov) → minimizesVulnerability ∧ responseMeasures

/-- 제20조제1항. 대통령 소속 국가위원회와 유역별 위원회. -/
abbrev committees (nationalUnderPresident basinCommitteesUnderNational : Prop) : Prop :=
  nationalUnderPresident ∧ basinCommitteesUnderNational

/-- 제21조제1항. 위원장을 포함한 국가물관리위원회 구성. -/
abbrev committeeSize (members chairs : Nat) : Prop := chairs = 2 ∧ 30 ≤ members ∧ members ≤ 50

/-- 제21조제2항. 국가물관리위원회의 두 위원장. -/
abbrev chairs (primeMinister presidentialAppointee qualifiedUnderA qualifiedUnderB : Prop) : Prop :=
  primeMinister ∧ presidentialAppointee ∧ (qualifiedUnderA ∨ qualifiedUnderB)

/-- 제23조제1항. 유역물관리위원회의 구성의 수치 요건 ‘30명 이상’. -/
abbrev bound23p1n1 (persons : Nat) : Prop := persons ≥ 30

/-- 제23조제1항. 유역물관리위원회의 구성의 수치 요건 ‘50명 이내’. -/
abbrev bound23p1n2 (persons : Nat) : Prop := persons ≤ 50

/-- 제25조제1항. 위원의 임기 등의 임기 연수. -/
def termYears25p1 : Nat := 3

/-- 제27조제1항. 국가계획의 수립 주기와 협의ㆍ심의. -/
abbrev nationalPlan (consultedAgencies consultedBasinChairs deliberated adoptedWithRequiredItems : Prop) (years : Nat) : Prop :=
  years = 10 ∧ consultedAgencies ∧ consultedBasinChairs ∧ deliberated ∧ adoptedWithRequiredItems

/-- 제27조제2항. 국가물관리기본계획의 수립 등의 주기 중 ‘5년마다’. -/
def intervalYears27p2 : Nat := 5

/-- 제28조제1항. 유역물관리종합계획의 수립의 주기 중 ‘10년마다’. -/
def intervalYears28p1 : Nat := 10

/-- 제28조제2항. 유역물관리종합계획의 수립의 주기 중 ‘5년마다’. -/
def intervalYears28p2 : Nat := 5

/-- 제33조제1항. 조정의 처리의 수치 요건 ‘90일 이내’. -/
abbrev bound33p1 (days : Nat) : Prop := days ≤ 90

/-- 제33조제3항. 조정의 처리의 수치 요건 ‘30일 이내’. -/
abbrev bound33p3n1 (days : Nat) : Prop := days ≤ 30

/-- 제33조제3항. 조정의 처리의 수치 요건 ‘30일 이내’. -/
abbrev bound33p3n2 (days : Nat) : Prop := days ≤ 30

/-- 제44조. 재정지원 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem44
    (item1 : Prop) -- 물문화 육성
    (item2 : Prop) -- 물관리 국제협력
    (item3 : Prop) -- 북한의 수자원 조사ㆍ연구 등
    (item4 : Prop) -- 물관리에 관한 조사ㆍ연구와 기술개발
    (item5 : Prop) -- 물관리 전문인력의 양성
    (item6 : Prop) -- 물관리 자료의 표준화ㆍ정보화
    (item7 : Prop) -- 물관리에 관한 교육ㆍ홍보
    (item8 : Prop) -- 물과 관련한 기술의 수출
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

end KoreanLaw.WaterManagement
