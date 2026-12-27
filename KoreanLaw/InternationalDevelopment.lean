import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제개발협력기본법 -/

namespace KoreanLaw.InternationalDevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국제개발협력» : LegalTerm .internationalDevelopment :=
  ⟨"국제개발협력", "제2조제1호", "\"국제개발협력\"이란 국가ㆍ지방자치단체 또는 공공기관이 개발도상국의 발전과 복지증진을 위하여 개발도상국에 직접 또는 간접적으로 제공하는 무상 또는 유상의 개발협력(이하 \"양자간 개발협력\"이라 한다)과 국제기구를 통하여 제공하는 다자간 개발협력을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«개발도상국» : LegalTerm .internationalDevelopment :=
  ⟨"개발도상국", "제2조제2호", "\"개발도상국\"이란 경제협력개발기구 개발원조위원회가 정한 공적개발원조 대상국(지역을 포함한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국제기구» : LegalTerm .internationalDevelopment :=
  ⟨"국제기구", "제2조제3호", "\"국제기구\"란 경제협력개발기구 개발원조위원회가 정한 개발관련 국제기구(비정부간기구를 포함한다)를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«무상협력» : LegalTerm .internationalDevelopment :=
  ⟨"무상협력", "제2조제4호", "양자간 개발협력 중 \"무상협력\"이란 개발도상국에 대하여 현금ㆍ현물ㆍ인력ㆍ기술협력 등의 형태로 제공하는 것으로서 긴급재난구호를 포함하며 상환의무가 없는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«유상협력» : LegalTerm .internationalDevelopment :=
  ⟨"유상협력", "제2조제5호", "양자간 개발협력 중 \"유상협력\"이란 이자율ㆍ상환기간 및 거치기간 등에 있어서 개발도상국이 국제 자본시장에서 자금을 상업적 조건으로 차입할 수 있는 것보다 유리한 조건으로 개발도상국에 제공하는 현금 또는 현물 등으로서 상환의무가 있는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«다자간 개발협력» : LegalTerm .internationalDevelopment :=
  ⟨"다자간 개발협력", "제2조제6호", "\"다자간 개발협력\"이란 국제기구에 대한 출연ㆍ출자 및 양허성 차관 등을 통하여 개발도상국에게 간접적으로 제공하는 국제개발협력을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«주관기관» : LegalTerm .internationalDevelopment :=
  ⟨"주관기관", "제2조제7호", "\"주관기관\"이란 제12조에 따라 소관 분야의 국제개발협력과 관련된 정책의 수립 및 사업의 추진에 관한 사항을 총괄하는 중앙행정기관을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«시행기관» : LegalTerm .internationalDevelopment :=
  ⟨"시행기관", "제2조제8호", "\"시행기관\"이란 국제개발협력과 관련한 사업을 실시하는 중앙행정기관, 지방자치단체 및 공공기관을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«국제개발협력위원회» : Institution .internationalDevelopment :=
  ⟨"국제개발협력위원회", "제7조제1항", .required, "국제개발협력에 관한 계획ㆍ전략 및 정책이 종합적ㆍ체계적으로 추진될 수 있도록 주요 사항을 조정 및 심사ㆍ의결하기 위하여 국무총리 소속으로 국제개발협력위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제7조제5항. 설치 선언. -/
def «설치».«실무위원회» : Institution .internationalDevelopment :=
  ⟨"실무위원회", "제7조제5항", .required, "위원회가 회의에 부칠 안건에 관하여 사전에 협의ㆍ조정하고 위원회가 위임한 사항을 처리하게 하기 위하여 위원회에 국제개발협력 실무위원회(이하 \"실무위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 국제개발협력 사업 추진 시 고려사항. -/
abbrev project (coveredAuthority pursuesProject considersPurpose considersPrinciples considersGoals : Prop) : Prop :=
  coveredAuthority ∧ pursuesProject → considersPurpose ∧ considersPrinciples ∧ considersGoals

/-- 제6조제1항. 관련 법률의 제정ㆍ개정. -/
abbrev legislation (developmentCooperation enacts amends meetsPurpose meetsPrinciples : Prop) : Prop :=
  developmentCooperation ∧ (enacts ∨ amends) → meetsPurpose ∧ meetsPrinciples

/-- 제7조제1항. 국무총리 소속 국제개발협력위원회. -/
abbrev committee (established underPrimeMinister : Prop) : Prop :=
  established ∧ underPrimeMinister

/-- 제7조제2항. 위원장을 포함한 위원 수. -/
abbrev committeeSize (total chairs : Nat) : Prop := chairs = 1 ∧ chairs ≤ total ∧ total ≤ 30

/-- 제7조제2항. 위촉위원 중 특정 성별 비율의 상한. -/
abbrev genderShare (ofGivenGender appointed : Nat) : Prop :=
  10 * ofGivenGender ≤ 6 * appointed

/-- 제7조제3항. 국제개발협력위원회 위원장. -/
abbrev chair (isPrimeMinister isChair : Prop) : Prop := isPrimeMinister → isChair

/-- 제7조제5항. 실무위원회의 설치와 업무. -/
abbrev workingCommittee (established priorConsultation coordination delegatedWork : Prop) : Prop :=
  established ∧ priorConsultation ∧ coordination ∧ delegatedWork

/-- 제8조. 위원의 해촉 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem8
    (item1 : Prop) -- 사고 또는 신체적ㆍ정신적 질환으로 장기간 직무를 수행할 수 없게 된 경우
    (item2 : Prop) -- 직무와 관련된 비위사실이 있는 경우
    (item3 : Prop) -- 직무태만, 품위손상이나 그 밖의 사유로 인하여 위원으로 적합하지 아니하다고 인정되는 경우
    (item4 : Prop) -- 위원 스스로 직무를 수행하는 것이 곤란하다고 의사를 밝히는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 종합기본계획의 심사ㆍ의결 주기. -/
abbrev basicPlan (examined resolved : Prop) (years : Nat) : Prop :=
  years = 5 ∧ examined ∧ resolved

/-- 제11조제2항. 국제개발협력 종합기본계획의 수립 등 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems11p2
    (item1 : Prop) -- 국제개발협력 정책의 기본방향
    (item2 : Prop) -- 국내외 국제개발협력 환경 분석
    (item3 : Prop) -- 국제개발협력의 규모 및 운용계획
    (item4 : Prop) -- 국제개발협력의 투명성 증진을 위한 계획
    (item5 : Prop) -- 지역별ㆍ주요 분야별 추진방향
    (item6 : Prop) -- 대외정책 목표 달성을 위한 국제개발협력 추진전략
    (item7 : Prop) -- 제17조에 따른 민간국제개발협력단체 등에 대한 지원의 기본방향
    (item8 : Prop) -- 국제개발협력 관련 기관ㆍ단체 등의 역량 강화 및 제19조에 따른 전문 인력 양성 기본방향
    (item9 : Prop) -- 그 밖에 국제개발협력과 관련하여 필요하다고 인정하는 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제11조제3항. 국제개발협력 종합기본계획의 수립 등의 주기 중 ‘5년마다’. -/
def intervalYears11p3 : Nat := 5

/-- 제12조제1항. 양자간 개발협력의 형태. -/
inductive BilateralAid where
  | concessionalLoan | grant
  deriving Repr, DecidableEq

/-- 제12조제1항. 개발협력 주관기관의 구분. -/
inductive LeadMinister where
  | financeAndEconomy | foreignAffairs
  deriving Repr, DecidableEq

/-- 제12조제1항. 양자간 유상ㆍ무상 협력의 주관기관. -/
def bilateralLead : BilateralAid → LeadMinister
  | .concessionalLoan => .financeAndEconomy
  | .grant => .foreignAffairs

/-- 제12조제2항. 법정 국제금융기구ㆍ녹색기후기금과 그 밖의 기구의 주관기관. -/
def multilateralLead (coveredFinancialInstitution greenClimateFund : Bool) : LeadMinister :=
  if coveredFinancialInstitution || greenClimateFund then .financeAndEconomy else .foreignAffairs

/-- 제15조제1항. 중점협력대상국의 선정과 자료 요청. -/
abbrev priorityCountries (consideredPlan includesLeastDeveloped consultedLead maySelect mayRequestMaterials : Prop) : Prop :=
  consideredPlan ∧ includesLeastDeveloped ∧ consultedLead → maySelect ∧ mayRequestMaterials

/-- 제17조제1항. 민간단체 또는 그 연합체 지원. -/
abbrev civilSociety (organization federation alignedWithPrinciplesAndGoals consultedLead maySupport : Prop) : Prop :=
  (organization ∨ federation) ∧ alignedWithPrinciplesAndGoals ∧ consultedLead → maySupport

/-- 제18조제1항. 국민 참여를 위한 홍보와 인식 제고. -/
abbrev outreach (preparedPublicity preparedAwarenessMeasures implemented : Prop) : Prop :=
  preparedPublicity ∧ preparedAwarenessMeasures ∧ implemented

/-- 제18조의2제1항. 국제개발협력의 날의 월과 일. -/
def calendarDate18a2p1 : Nat × Nat := (11, 25)

/-- 제19조제1항. 국가의 분야별 전문 인력 양성 노력. -/
abbrev specialists (state strivesToTrainSpecialists : Prop) : Prop :=
  state → strivesToTrainSpecialists

/-- 제23조제3항. 재외공관의 역할의 수치 요건 ‘1회 이상’. -/
abbrev bound23p3 (times : Nat) : Prop := times ≥ 1

end KoreanLaw.InternationalDevelopment
