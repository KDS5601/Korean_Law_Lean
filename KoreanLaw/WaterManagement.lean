import KoreanLaw.Core

/-! 물관리기본법 -/

namespace KoreanLaw.WaterManagement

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
