import KoreanLaw.Core

/-! 건축기본법 -/

namespace KoreanLaw.Architecture

/-- 제4조제1항. 국가와 지방자치단체의 건축정책 수립ㆍ시행. -/
abbrev policy (state localGov comprehensive adopted implemented fitsNationalPolicy fitsLocalConditions : Prop) : Prop :=
  (state → comprehensive ∧ adopted ∧ implemented) ∧
  (localGov → fitsNationalPolicy ∧ fitsLocalConditions ∧ adopted ∧ implemented)

/-- 제5조제1항. 국민의 참여와 협력 노력. -/
abbrev participation (citizen participationEffort cooperationEffort : Prop) : Prop :=
  citizen → participationEffort ∧ cooperationEffort

/-- 제5조제2항. 건축주와 발주자의 선정 절차 및 대가 지급. -/
abbrev commissioning (buildingClient contractingAuthority fairCriteria fairProcedure properPayment : Prop) : Prop :=
  (buildingClient ∨ contractingAuthority) → fairCriteria ∧ fairProcedure ∧ properPayment

/-- 제5조제2항. 소유자와 관리자의 유지ㆍ관리. -/
abbrev maintenance (owner manager maintainsForPublicValue managesForPublicValue : Prop) : Prop :=
  (owner ∨ manager) → maintainsForPublicValue ∧ managesForPublicValue

/-- 제7조제1항. 재난 대비와 안전수준 유지 시책. -/
abbrev safety (state localGov safeConstructionMeasures ongoingSafetyMeasures : Prop) : Prop :=
  (state ∨ localGov) → safeConstructionMeasures ∧ ongoingSafetyMeasures

/-- 제9조제1항. 조성과 사용의 전 과정에서 문화적 가치 향상. -/
abbrev culturalValue (owner manager enhancesValueThroughout : Prop) : Prop :=
  (owner ∨ manager) → enhancesValueThroughout

/-- 제10조제1항. 건축정책기본계획의 주기와 이행. -/
abbrev nationalPlan (established implemented : Prop) (years : Nat) : Prop :=
  years = 5 ∧ established ∧ implemented

/-- 제10조제2항. 건축정책기본계획의 수립ㆍ변경 절차. -/
abbrev nationalProcedure (establishes changes consulted opinionsHeard deliberatedAfterInput reportedToPresident finalizedAfterReport : Prop) : Prop :=
  (establishes ∨ changes) → consulted ∧ opinionsHeard ∧ deliberatedAfterInput ∧
    reportedToPresident ∧ finalizedAfterReport

/-- 제11조. 건축정책기본계획의 내용 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems11
    (item1 : Prop) -- 건축의 현황 및 여건변화, 전망에 관한 사항
    (item2 : Prop) -- 건축정책의 기본목표 및 추진방향
    (item3 : Prop) -- 건축의 품격 및 품질 향상에 관한 사항
    (item4 : Prop) -- 도시경관 향상을 위한 통합된 건축디자인에 관한 사항
    (item5 : Prop) -- 지역의 건축에 관한 발전 및 지원대책
    (item6 : Prop) -- 우수한 설계기법 및 첨단건축물 등 연구개발에 관한 사항
    (item7 : Prop) -- 건축분야 전문인력의 육성ㆍ지원 및 관리에 관한 사항
    (item8 : Prop) -- 건축디자인 등 건축의 국제경쟁력 향상에 관한 사항
    (item9 : Prop) -- 건축문화 기반구축에 관한 사항
    (item10 : Prop) -- 건축 관련 기술의 개발ㆍ보급 및 선도시범사업에 관한 사항
    (item11 : Prop) -- 건축정책기본계획의 시행 및 그 밖에 대통령령으로 정하는 건축진흥에 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제12조제1항. 광역건축기본계획 수립ㆍ시행. -/
abbrev regionalPlan (governor followsNationalPlan established implemented : Prop) (years : Nat) : Prop :=
  governor → followsNationalPlan ∧ years = 5 ∧ established ∧ implemented

/-- 제12조제1항. 필요한 경우 기초건축기본계획을 수립ㆍ시행할 수 있는 범위. -/
abbrev localPlan (municipalHead necessary followsBothPlans mayPlanAndImplement : Prop) (years : Nat) : Prop :=
  municipalHead ∧ necessary ∧ followsBothPlans ∧ years = 5 → mayPlanAndImplement

/-- 제13조제1항. 대통령 소속 국가건축정책위원회. -/
abbrev committee (established underPresident : Prop) : Prop := established ∧ underPresident

/-- 제13조제2항. 위원장을 포함한 위원 정수. -/
abbrev committeeSize (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 30

/-- 제13조제3항. 위촉위원 중 위원장의 지명. -/
abbrev chair (isChair appointedMember designatedByPresident : Prop) : Prop :=
  isChair → appointedMember ∧ designatedByPresident

/-- 제15조제1항. 건축정책에 관한 국회 보고의 주기 및 절차. -/
abbrev parliamentaryReport (committeeHeard prepared submittedToStandingCommittee : Prop) (years : Nat) : Prop :=
  years = 2 ∧ committeeHeard ∧ prepared ∧ submittedToStandingCommittee

/-- 제17조제1항. 기획단 설치. -/
abbrev planningGroup (establishedInCommittee handlesCommitteeAffairs : Prop) : Prop :=
  establishedInCommittee ∧ handlesCommitteeAffairs

/-- 제18조제1항. 광역 및 기초 건축위원회의 설치 권한. -/
abbrev regionalCommittees (governor municipalHead maySetUpRegional maySetUpLocal : Prop) : Prop :=
  (governor → maySetUpRegional) ∧ (municipalHead → maySetUpLocal)

/-- 제26조제3항. 한국건축규정의 개선 노력의 주기 중 ‘3년마다’. -/
def intervalYears26p3 : Nat := 3

/-- 제26조제4항. 한국건축규정의 개선 노력의 주기 중 ‘3년마다’. -/
def intervalYears26p4 : Nat := 3

end KoreanLaw.Architecture
