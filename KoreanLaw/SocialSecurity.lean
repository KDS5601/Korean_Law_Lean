import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사회보장기본법 -/

namespace KoreanLaw.SocialSecurity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«사회보장» : LegalTerm .socialSecurity :=
  ⟨"사회보장", "제3조제1호", "\"사회보장\"이란 출산, 양육, 실업, 노령, 장애, 질병, 빈곤 및 사망 등의 사회적 위험으로부터 모든 국민을 보호하고 국민 삶의 질을 향상시키는 데 필요한 소득ㆍ서비스를 보장하는 사회보험, 공공부조, 사회서비스를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«사회보험» : LegalTerm .socialSecurity :=
  ⟨"사회보험", "제3조제2호", "\"사회보험\"이란 국민에게 발생하는 사회적 위험을 보험의 방식으로 대처함으로써 국민의 건강과 소득을 보장하는 제도를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«공공부조» : LegalTerm .socialSecurity :=
  ⟨"공공부조", "제3조제3호", "\"공공부조\"(公共扶助)란 국가와 지방자치단체의 책임 하에 생활 유지 능력이 없거나 생활이 어려운 국민의 최저생활을 보장하고 자립을 지원하는 제도를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«사회서비스» : LegalTerm .socialSecurity :=
  ⟨"사회서비스", "제3조제4호", "\"사회서비스\"란 국가ㆍ지방자치단체 및 민간부문의 도움이 필요한 모든 국민에게 복지, 보건의료, 교육, 고용, 주거, 문화, 환경 등의 분야에서 인간다운 생활을 보장하고 상담, 재활, 돌봄, 정보의 제공, 관련 시설의 이용, 역량 개발, 사회참여 지원 등을 통하여 국민의 삶의 질이 향상되도록 지원하는 제도를 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«평생사회안전망» : LegalTerm .socialSecurity :=
  ⟨"평생사회안전망", "제3조제5호", "\"평생사회안전망\"이란 생애주기에 걸쳐 보편적으로 충족되어야 하는 기본욕구와 특정한 사회위험에 의하여 발생하는 특수욕구를 동시에 고려하여 소득ㆍ서비스를 보장하는 맞춤형 사회보장제도를 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«사회보장 행정데이터» : LegalTerm .socialSecurity :=
  ⟨"사회보장 행정데이터", "제3조제6호", "\"사회보장 행정데이터\"란 국가, 지방자치단체, 공공기관 및 법인이 법령에 따라 생성 또는 취득하여 관리하고 있는 자료 또는 정보로서 사회보장 정책 수행에 필요한 자료 또는 정보를 말한다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«사회보장위원회» : Institution .socialSecurity :=
  ⟨"사회보장위원회", "제20조제1항", .required, "사회보장에 관한 주요 시책을 심의ㆍ조정하기 위하여 국무총리 소속으로 사회보장위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제21조제6항. 설치 선언. -/
def «설치».«실무위원회» : Institution .socialSecurity :=
  ⟨"실무위원회", "제21조제6항", .required, "위원회를 효율적으로 운영하고 위원회의 심의ㆍ조정 사항을 전문적으로 검토하기 위하여 위원회에 실무위원회를 두며, 실무위원회에 분야별 전문위원회를 둘 수 있다."⟩

/-- 제21조제6항. 설치 선언. -/
def «설치».«전문위원회» : Institution .socialSecurity :=
  ⟨"전문위원회", "제21조제6항", .optional, "위원회를 효율적으로 운영하고 위원회의 심의ㆍ조정 사항을 전문적으로 검토하기 위하여 위원회에 실무위원회를 두며, 실무위원회에 분야별 전문위원회를 둘 수 있다."⟩

/-- 제43조제1항. 설치 선언. -/
def «설치».«사회보장 행정데이터 분석센터» : Institution .socialSecurity :=
  ⟨"사회보장 행정데이터 분석센터", "제43조제1항", .optional, "보건복지부장관은 제42조에 따라 제공받은 사회보장 행정데이터의 원활한 분석, 활용 등을 위하여 사회보장 행정데이터 분석센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 국가와 지방자치단체의 책임 범위. -/
abbrev socialProtection (maintainLivingStandards improveLivingStandards : Prop) : Prop :=
  maintainLivingStandards ∧ improveLivingStandards

/-- 제6조제1항. 가정에 대한 노력. -/
abbrev familySupport (healthyFamilyMaintenance familyFunctionImprovement : Prop) : Prop :=
  healthyFamilyMaintenance ∧ familyFunctionImprovement

/-- 제9조. 법령에 따른 국민의 사회보장수급권. -/
abbrev entitlement (citizen rightToBenefitsUnderLaw : Prop) : Prop :=
  citizen → rightToBenefitsUnderLaw

/-- 제11조제1항. 사회보장급여 신청 원칙. -/
abbrev application (wantsBenefits statutoryException filedWithState filedWithLocalAuthority : Prop) : Prop :=
  wantsBenefits ∧ ¬ statutoryException → filedWithState ∨ filedWithLocalAuthority

/-- 제12조. 사회보장수급권의 보호. -/
abbrev protection (assigned pledged seized : Prop) : Prop := ¬ assigned ∧ ¬ pledged ∧ ¬ seized

/-- 제13조제1항. 사회보장수급권의 제한과 정지. -/
abbrev restriction (restricted suspended statutoryException : Prop) : Prop :=
  restricted ∨ suspended → statutoryException

/-- 제14조제1항. 수급권 포기의 통지. -/
abbrev waiver (authorizedAgency writtenNotice : Prop) : Prop :=
  authorizedAgency ∧ writtenNotice

/-- 제14조제2항. 수급권 포기의 취소 가능성. -/
def waiverRevocable : Bool := true

/-- 제16조제1항. 사회보장 기본계획 수립. -/
abbrev plan (consulted : Prop) (intervalYears : Nat) : Prop := consulted ∧ intervalYears = 5

/-- 제16조제2항. 사회보장 기본계획의 수립 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems16p2
    (item1 : Prop) -- 국내외 사회보장환경의 변화와 전망
    (item2 : Prop) -- 사회보장의 기본목표 및 중장기 추진방향
    (item3 : Prop) -- 주요 추진과제 및 추진방법
    (item4 : Prop) -- 필요한 재원의 규모와 조달방안
    (item5 : Prop) -- 사회보장 관련 기금 운용방안
    (item6 : Prop) -- 사회보장 전달체계
    (item7 : Prop) -- 그 밖에 사회보장정책의 추진에 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제18조제1항. 연간 시행계획. -/
abbrev implementation (basedOnPlan formulatedAnnually implementedAnnually : Prop) : Prop :=
  basedOnPlan ∧ formulatedAnnually ∧ implementedAnnually

/-- 제21조제1항. 위원회의 구성 등의 수치 요건 ‘30명 이내’. -/
abbrev bound21p1 (persons : Nat) : Prop := persons ≤ 30

/-- 제21조제3항. 위원회의 구성 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem21p3
    (item1 : Prop) -- 대통령령으로 정하는 관계 중앙행정기관의 장
    (item2 : Prop) -- 다음 각 목의 사람 중에서 대통령이 위촉하는 사람
    : Prop :=
  item1 ∨ item2

/-- 제21조제4항. 위원회의 구성 등의 임기 연수. -/
def termYears21p4 : Nat := 2

/-- 제30조의3제1항. 중장기 사회보장 재정추계의 주기 중 ‘3년마다’. -/
def intervalYears30a3p1 : Nat := 3

end KoreanLaw.SocialSecurity
