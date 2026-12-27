import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건강가정기본법 -/

namespace KoreanLaw.HealthyFamily

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«가족» : LegalTerm .healthyFamily :=
  ⟨"가족", "제3조제1호", "“가족”이라 함은 혼인ㆍ혈연ㆍ입양으로 이루어진 사회의 기본단위를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«가정» : LegalTerm .healthyFamily :=
  ⟨"가정", "제3조제2호", "“가정”이라 함은 가족구성원이 생계 또는 주거를 함께 하는 생활공동체로서 구성원의 일상적인 부양ㆍ양육ㆍ보호ㆍ교육 등이 이루어지는 생활단위를 말한다."⟩

/-- 제3조제2호의2. 정의 선언. -/
def «정의».«1인가구» : LegalTerm .healthyFamily :=
  ⟨"1인가구", "제3조제2호의2", "“1인가구”라 함은 1명이 단독으로 생계를 유지하고 있는 생활단위를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«건강가정» : LegalTerm .healthyFamily :=
  ⟨"건강가정", "제3조제3호", "“건강가정”이라 함은 가족구성원의 욕구가 충족되고 인간다운 삶이 보장되는 가정을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«건강가정사업» : LegalTerm .healthyFamily :=
  ⟨"건강가정사업", "제3조제4호", "“건강가정사업”이라 함은 건강가정을 저해하는 문제(이하 “가정문제”라 한다)의 발생을 예방하고 해결하기 위한 여러 가지 조치와 가족의 부양ㆍ양육ㆍ보호ㆍ교육 등의 가정기능을 강화하기 위한 사업을 말한다."⟩

/-- 제34조의2제1항. 설치 선언. -/
def «설치».«한국건강가정진흥원» : Institution .healthyFamily :=
  ⟨"한국건강가정진흥원", "제34조의2제1항", .required, "다양한 가족의 삶의 질 제고 및 가족역량 강화를 위한 가족정책을 효율적이고 체계적으로 지원하기 위하여 한국건강가정진흥원(이하 “진흥원”이라 한다)을 설립한다."⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«건강가정지원센터» : Institution .healthyFamily :=
  ⟨"건강가정지원센터", "제35조제1항", .required, "국가 및 지방자치단체는 가정문제의 예방ㆍ상담 및 치료, 건강가정의 유지를 위한 프로그램의 개발, 가족문화운동의 전개, 가정관련 정보 및 자료제공 등을 위하여 건강가정지원센터(이하 “센터”라 한다)를 설치ㆍ운영하여야 한다."⟩

/-- 제35조의2제1항. 설치 선언. -/
def «설치».«가족센터» : Institution .healthyFamily :=
  ⟨"가족센터", "제35조의2제1항", .optional, "국가 및 지방자치단체는 센터와 「다문화가족지원법」 제12조에 따른 다문화가족지원센터를 통합하여 가족센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 가족 구성원으로서 안정되고 인간다운 가정생활을 할 권리. -/
abbrev familyLife (citizen rightToStableAndDignifiedFamilyLife : Prop) : Prop :=
  citizen → rightToStableAndDignifiedFamilyLife

/-- 제4조제2항. 가정의 중요성 인식과 복지 향상 노력. -/
abbrev citizenDuty (citizen recognizesImportance worksForFamilyWelfare : Prop) : Prop :=
  citizen → recognizesImportance ∧ worksForFamilyWelfare

/-- 제5조제1항. 국가와 지방자치단체의 제도ㆍ여건 조성과 시책 추진. -/
abbrev publicDuties (state localGov arrangements conditions measures implementation : Prop) : Prop :=
  (state ∨ localGov) → arrangements ∧ conditions ∧ measures ∧ implementation

/-- 제7조. 가족 구성원의 공동 참여와 존중ㆍ신뢰. -/
abbrev members (member participatesInHousehold mutualRespect mutualTrust : Prop) : Prop :=
  member → participatesInHousehold ∧ mutualRespect ∧ mutualTrust

/-- 제9조제1항. 가족해체 예방을 위한 가족구성원의 노력. -/
abbrev prevention (member worksToPreventBreakup : Prop) : Prop :=
  member → worksToPreventBreakup

/-- 제9조제2항. 가족해체 예방을 위한 국가와 지방자치단체의 책무. -/
abbrev preventionMeasures (state localGov institutions policies : Prop) : Prop :=
  (state ∨ localGov) → institutions ∧ policies

/-- 제11조. 가정생활 관련 정보 제공 및 관리. -/
abbrev information (state localGov providesInformationToFullestExtent informationSystem : Prop) : Prop :=
  (state ∨ localGov) → providesInformationToFullestExtent ∧ informationSystem

/-- 제12조. 가정의 달. -/
def familyMonth : Nat := 5

/-- 제12조. 가정의 날. -/
def familyDay : Nat × Nat := (familyMonth, 15)

/-- 제15조제1항. 기본계획의 수립 주기와 협의. -/
abbrev basicPlan (consultedRelevantMinisters established : Prop) (years : Nat) : Prop :=
  years = 5 ∧ consultedRelevantMinisters ∧ established

/-- 제20조제1항. 가족실태조사의 주기 및 결과 발표. -/
abbrev familySurvey (surveyed resultsPublished : Prop) (years : Nat) : Prop :=
  years = 3 ∧ surveyed ∧ resultsPublished

/-- 제21조의2제3항. 위기가족긴급지원의 수치 요건 ‘1년 이내’. -/
abbrev bound21a2p3n1 (years : Nat) : Prop := years ≤ 1

/-- 제21조의2제3항. 위기가족긴급지원의 수치 요건 ‘3년 이내’. -/
abbrev bound21a2p3n2 (years : Nat) : Prop := years ≤ 3

/-- 제34조의2제4항. 한국건강가정진흥원의 설립 등 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems34a2p4
    (item1 : Prop) -- 목적
    (item2 : Prop) -- 명칭
    (item3 : Prop) -- 주된 사무소가 있는 곳
    (item4 : Prop) -- 자산에 관한 사항
    (item5 : Prop) -- 임원 및 직원에 관한 사항
    (item6 : Prop) -- 이사회의 운영
    (item7 : Prop) -- 사업범위 및 내용과 그 집행
    (item8 : Prop) -- 회계
    (item9 : Prop) -- 공고의 방법
    (item10 : Prop) -- 정관의 변경
    (item11 : Prop) -- 그 밖에 진흥원의 운영에 관한 중요 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제35조제3항. 건강가정지원센터 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems35p3
    (item1 : Prop) -- 대학 또는 이와 동등 이상의 학교를 졸업할 것(법령에 따라 이와 같은 수준 이상의 학력이 있다고 인정되는 경우를 포함한다)
    (item2 : Prop) -- 제1호에 따른 학력 취득과정이나 그 밖에 성평등가족부장관이 인정하는 방법으로 사회복지학ㆍ가정학ㆍ여성학 등 성평등가족부령으로 정하는 관련 교과목을 이수할 것
    : Prop :=
  item1 ∧ item2

/-- 제35조의4제1항. 사업수행실적 평가의 주기 중 ‘3년마다’. -/
def intervalYears35a4p1 : Nat := 3

end KoreanLaw.HealthyFamily
