import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건축기본법 -/

namespace KoreanLaw.Architecture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«건축물» : LegalTerm .architecture :=
  ⟨"건축물", "제3조제1호", "\"건축물\"이란 토지에 정착하는 공작물 중 지붕과 기둥 또는 벽이 있는 것과 이에 부수되는 시설물을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«공간환경» : LegalTerm .architecture :=
  ⟨"공간환경", "제3조제2호", "\"공간환경(空間環境)\"이란 건축물이 이루는 공간구조ㆍ공공공간 및 경관을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«공공공간» : LegalTerm .architecture :=
  ⟨"공공공간", "제3조제3호", "\"공공공간(公共空間)\"이란 가로ㆍ공원ㆍ광장 등의 공간과 그 안에 부속되어 공중(公衆)이 이용하는 시설물을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«건축디자인» : LegalTerm .architecture :=
  ⟨"건축디자인", "제3조제4호", "\"건축디자인\"이란 품격과 품질이 우수한 건축물과 공간환경의 조성으로 건축의 공공성을 실현하기 위하여 건축물과 공간환경을 기획ㆍ설계하고 개선하는 행위를 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«품격» : LegalTerm .architecture :=
  ⟨"품격", "제3조제5호", "\"품격\"이란 주변환경과의 관계, 규모, 형태, 구조, 재료, 시공수준 등을 통하여 그 목적과 지역의 정체성을 창출할 수 있는 적절성을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«품질» : LegalTerm .architecture :=
  ⟨"품질", "제3조제6호", "\"품질\"이란 안전, 보건, 기능, 쾌적, 자원절약과 재활용 등의 객관적 성능을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«건축» : LegalTerm .architecture :=
  ⟨"건축", "제3조제7호", "\"건축\"이란 건축물과 공간환경을 기획, 설계, 시공 및 유지관리하는 것을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«국가건축정책위원회» : Institution .architecture :=
  ⟨"국가건축정책위원회", "제13조제1항", .required, "건축분야의 중요한 정책을 심의하고 관계 부처의 건축정책의 조정 및 그 밖에 이 법으로 정하는 사항을 시행하기 위하여 대통령 소속으로 국가건축정책위원회를 둔다."⟩

/-- 제13조제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .architecture :=
  ⟨"분과위원회", "제13조제4항", .optional, "국가건축정책위원회는 소관 사무를 전문적으로 수행하기 위하여 분과위원회를 설치ㆍ운영할 수 있다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구건축정책위원회» : Institution .architecture :=
  ⟨"시ㆍ군ㆍ구건축정책위원회", "제18조제1항", .optional, "지역의 건축분야의 중요한 정책의 심의 및 그 밖에 이 법으로 정하는 사항을 시행하기 위하여 시ㆍ도지사 소속으로 시ㆍ도건축정책위원회(이하 \"광역건축위원회\"라 한다)를, 시장ㆍ군수ㆍ구청장 소속으로 시ㆍ군ㆍ구건축정책위원회(이하 \"기초건축위원회\"라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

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
