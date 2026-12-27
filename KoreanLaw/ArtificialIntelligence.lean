import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인공지능 발전과 신뢰 기반 조성 등에 관한 기본법 -/

namespace KoreanLaw.ArtificialIntelligence

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인공지능» : LegalTerm .artificialIntelligence :=
  ⟨"인공지능", "제2조제1호", "“인공지능”이란 학습, 추론, 지각, 판단, 언어의 이해 등 인간이 가진 지적 능력을 전자적 방법으로 구현한 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«인공지능시스템» : LegalTerm .artificialIntelligence :=
  ⟨"인공지능시스템", "제2조제2호", "“인공지능시스템”이란 다양한 수준의 자율성과 적응성을 가지고 주어진 목표를 위하여 실제 및 가상환경에 영향을 미치는 예측, 추천, 결정 등의 결과물을 추론하는 인공지능 기반 시스템을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«인공지능기술» : LegalTerm .artificialIntelligence :=
  ⟨"인공지능기술", "제2조제3호", "“인공지능기술”이란 인공지능을 구현하기 위하여 필요한 하드웨어ㆍ소프트웨어 기술 또는 그 활용 기술을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«고영향 인공지능» : LegalTerm .artificialIntelligence :=
  ⟨"고영향 인공지능", "제2조제4호", "“고영향 인공지능”이란 사람의 생명, 신체의 안전 및 기본권에 중대한 영향을 미치거나 위험을 초래할 우려가 있는 인공지능시스템으로서 다음 각 목의 어느 하나의 영역에서 활용되는 것을 말한다.\n가. 「에너지법」 제2조제1호에 따른 에너지의 공급\n나. 「먹는물관리법」 제3조제1호에 따른 먹는물의 생산 공정\n다. 「보건의료기본법」 제3조제1호에 따른 보건의료의 제공 및 이용체계의 구축ㆍ운영\n라. 「의료기기법」 제2조제1항에 따른 의료기기 및 「디지털의료제품법」 제2조제2호에 따른 디지털의료기기의 개발 및 이용\n마. 「원자력시설 등의 방호 및 방사능 방재 대책법」 제2조제1항제1호에 따른 핵물질과 같은 항 제2호에 따른 원자력시설의 안전한 관리 및 운영\n바. 범죄 수사나 체포 업무를 위한 생체인식정보(얼굴ㆍ지문ㆍ홍채 및 손바닥 정맥 등 개인을 식별할 수 있는 신체적ㆍ생리적ㆍ행동적 특징에 관한 개인정보를 말한다)의 분석ㆍ활용\n사. 채용, 대출 심사 등 개인의 권리ㆍ의무 관계에 중대한 영향을 미치는 판단 또는 평가\n아. 「교통안전법」 제2조제1호부터 제3호까지에 따른 교통수단, 교통시설, 교통체계의 주요한 작동 및 운영\n자. 공공서비스 제공에 필요한 자격 확인 및 결정 또는 비용징수 등 국민에게 영향을 미치는 국가, 지방자치단체, 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관 등(이하 “국가기관등”이라 한다)의 의사결정\n차. 「교육기본법」 제9조제1항에 따른 유아교육ㆍ초등교육 및 중등교육에서의 학생 평가\n카. 그 밖에 사람의 생명ㆍ신체의 안전 및 기본권 보호에 중대한 영향을 미치는 영역으로서 대통령령으로 정하는 영역"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«생성형 인공지능» : LegalTerm .artificialIntelligence :=
  ⟨"생성형 인공지능", "제2조제5호", "“생성형 인공지능”이란 입력한 데이터(「데이터 산업진흥 및 이용촉진에 관한 기본법」 제2조제1호에 따른 데이터를 말한다. 이하 같다)의 구조와 특성을 모방하여 글, 소리, 그림, 영상, 그 밖의 다양한 결과물을 생성하는 인공지능시스템을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«인공지능산업» : LegalTerm .artificialIntelligence :=
  ⟨"인공지능산업", "제2조제6호", "“인공지능산업”이란 인공지능 또는 인공지능기술을 활용한 제품(이하 “인공지능제품”이라 한다)을 개발ㆍ제조ㆍ생산 또는 유통하거나 이와 관련한 서비스(이하 “인공지능서비스”라 한다)를 제공하는 산업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«인공지능사업자» : LegalTerm .artificialIntelligence :=
  ⟨"인공지능사업자", "제2조제7호", "“인공지능사업자”란 인공지능산업과 관련된 사업을 하는 자로서 다음 각 목의 어느 하나에 해당하는 법인, 단체, 개인 및 국가기관등을 말한다.\n가. 인공지능개발사업자: 인공지능을 개발하여 제공하는 자\n나. 인공지능이용사업자: 가목의 사업자가 제공한 인공지능을 이용하여 인공지능제품 또는 인공지능서비스를 제공하는 자"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .artificialIntelligence :=
  ⟨"이용자", "제2조제8호", "“이용자”란 인공지능제품 또는 인공지능서비스를 제공받는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«영향받는 자» : LegalTerm .artificialIntelligence :=
  ⟨"영향받는 자", "제2조제9호", "“영향받는 자”란 인공지능제품 또는 인공지능서비스에 의하여 자신의 생명, 신체의 안전 및 기본권에 중대한 영향을 받는 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«인공지능사회» : LegalTerm .artificialIntelligence :=
  ⟨"인공지능사회", "제2조제10호", "“인공지능사회”란 인공지능을 통하여 산업ㆍ경제, 사회ㆍ문화, 행정 등 모든 분야에서 가치를 창출하고 발전을 이끌어가는 사회를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«인공지능윤리» : LegalTerm .artificialIntelligence :=
  ⟨"인공지능윤리", "제2조제11호", "“인공지능윤리”란 인간의 존엄성에 대한 존중을 기초로 하여, 국민의 권익과 생명ㆍ재산을 보호할 수 있는 안전하고 신뢰할 수 있는 인공지능사회를 구현하기 위하여 인공지능의 개발, 제공 및 이용 등 모든 영역에서 사회구성원이 지켜야 할 윤리적 기준을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«학습용데이터» : LegalTerm .artificialIntelligence :=
  ⟨"학습용데이터", "제2조제12호", "“학습용데이터”란 인공지능의 개발ㆍ활용 등에 사용되는 데이터를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«국가인공지능전략위원회» : Institution .artificialIntelligence :=
  ⟨"국가인공지능전략위원회", "제7조제1항", .required, "인공지능 발전과 신뢰 기반 조성 등을 위한 주요 정책 등에 관한 사항을 심의ㆍ의결하기 위하여 대통령 소속으로 국가인공지능전략위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .artificialIntelligence :=
  ⟨"분과위원회", "제10조제1항", .optional, "위원회는 위원회의 업무를 전문 분야별로 수행하기 위하여 필요한 경우 분과위원회를 둘 수 있다."⟩

/-- 제10조제2항. 설치 선언. -/
def «설치».«특별위원회» : Institution .artificialIntelligence :=
  ⟨"특별위원회", "제10조제2항", .optional, "위원회는 인공지능등 관련 특정 현안을 논의하기 위하여 필요한 경우 특별위원회를 둘 수 있다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«민간자율인공지능윤리위원회» : Institution .artificialIntelligence :=
  ⟨"민간자율인공지능윤리위원회", "제28조제1항", .optional, "다음 각 호의 기관 또는 단체는 윤리원칙을 준수하기 위하여 민간자율인공지능윤리위원회(이하 “민간자율위원회”라 한다)를 둘 수 있다.\n1. 인공지능기술 연구 및 개발을 수행하는 사람이 소속된 교육기관ㆍ연구기관\n2. 인공지능사업자\n3. 그 밖에 대통령령으로 정하는 인공지능기술 관련 기관"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제4호. 고영향 인공지능의 영향ㆍ위험 요건과 가목부터 카목까지의 활용 영역 요건. -/
abbrev highImpact (significantImpact risk listedUse : Prop) : Prop :=
  (significantImpact ∨ risk) ∧ listedUse

/-- 제2조제7호. 관련 사업을 하는 자 중 개발ㆍ제공 또는 이를 이용한 제품ㆍ서비스 제공 사업자. -/
abbrev operator (inIndustry developerProvider downstreamProvider : Prop) : Prop :=
  inIndustry ∧ (developerProvider ∨ downstreamProvider)

/-- 제4조. 국외 행위의 적용 요건. 국방ㆍ국가안보 전용이면서 대통령령으로 정한 경우는 제외한다. -/
abbrev overseasScope (domesticMarket domesticUsers solelyDefenseOrSecurity designated : Prop) : Prop :=
  (domesticMarket ∨ domesticUsers) ∧ ¬ (solelyDefenseOrSecurity ∧ designated)

/-- 제5조제1항. 다른 법률에 특별한 규정이 없으면 이 법을 따른다. -/
abbrev defaultRule (specialProvision applies : Prop) : Prop := ¬ specialProvision → applies

/-- 제6조제1항. 인공지능 기본계획 수립 주기. -/
def planIntervalYears : Nat := 3

/-- 제6조제4항. 자료 제출 요청을 받은 기관의 장의 의무. -/
abbrev supplyData (requested specialCircumstances submitted : Prop) : Prop :=
  requested ∧ ¬ specialCircumstances → submitted

/-- 제7조제2항. 국가인공지능전략위원회의 정원, 제4항제4호 위촉위원 과반수, 성별 구성. -/
abbrev committee (chairs deputies total experts : Nat) (singleGender : Prop) : Prop :=
  chairs = 1 ∧ deputies ≤ 3 ∧ chairs + deputies ≤ total ∧ total ≤ 60 ∧
    experts ≤ total ∧ majority experts total ∧ ¬ singleGender

/-- 제7조제7항. 제4항제4호 위촉위원의 임기와 연임 횟수. -/
abbrev expertTerm (years renewals : Nat) : Prop := years = 2 ∧ renewals ≤ 1

/-- 제7조제11항. 개의에는 위원 과반수, 의결에는 출석위원 과반수가 필요하다. -/
abbrev passes (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제9조제1항. 위원 본인ㆍ소속 단체의 직접적 이해관계 또는 가족의 이해관계. -/
abbrev excluded (directInterest organizationInterest familyInterest : Prop) : Prop :=
  directInterest ∨ organizationInterest ∨ familyInterest

/-- 제17조의2제1항. 경제적 이용 곤란과 예산ㆍ이용비용 범위 안의 지원. -/
abbrev assistance (financialDifficulty : Prop) (budget cost subsidy : Nat) : Prop :=
  financialDifficulty ∧ subsidy ≤ budget ∧ subsidy ≤ cost

/-- 제26조제6항. 한국인공지능진흥협회 설립ㆍ지정 인가 사실의 공고. -/
abbrev announceApproval (approved announced : Prop) : Prop := approved → announced

/-- 제30조제3항. 고영향 인공지능 제공자의 사전 검ㆍ인증 노력 의무. -/
abbrev certification (providesHighImpact soughtPriorCertification : Prop) : Prop :=
  providesHighImpact → soughtPriorCertification

/-- 제31조제1항. 고영향 또는 생성형 인공지능 제품ㆍ서비스의 사전고지 원칙.
제4항의 대통령령상 예외 해당 여부는 별도 입력한다. -/
abbrev priorNotice (intendsSupply highImpactUse generativeUse exempt notifiedBefore : Prop) : Prop :=
  intendsSupply ∧ (highImpactUse ∨ generativeUse) ∧ ¬ exempt → notifiedBefore

/-- 제31조제2항. 생성형 인공지능 또는 이를 이용한 제품ㆍ서비스 제공 시 결과물의 표시. -/
abbrev outputLabel (generativeSystem generativeProductOrService exempt labeled : Prop) : Prop :=
  (generativeSystem ∨ generativeProductOrService) ∧ ¬ exempt → labeled

/-- 제31조제3항. 실제와 구분하기 어려운 가상 결과물의 명확한 고지 또는 표시.
예술적ㆍ창의적 표현의 전시ㆍ향유를 저해하지 않는 방식도 허용된다. -/
abbrev syntheticMedia (realisticSyntheticOutput exempt clearNotice clearLabel : Prop) : Prop :=
  realisticSyntheticOutput ∧ ¬ exempt → clearNotice ∨ clearLabel

/-- 제32조제1항ㆍ제2항. 누적 학습 연산량이 대통령령상 기준 이상일 때의 안전성 조치와 결과 제출. -/
abbrev safety (compute threshold : Nat)
    (identified assessed mitigated monitoringAndResponse submitted : Prop) : Prop :=
  threshold ≤ compute → identified ∧ assessed ∧ mitigated ∧ monitoringAndResponse ∧ submitted

/-- 제33조제1항ㆍ제2항. 사업자의 사전 검토와 확인 요청을 받은 장관의 확인. -/
abbrev review (provides priorReview requested ministerConfirmed : Prop) : Prop :=
  (provides → priorReview) ∧ (requested → ministerConfirmed)

/-- 제34조제1항ㆍ제3항. 고영향 인공지능 관련 조치와 다른 법령상 동등한 조치의 이행 간주.
설명 방안은 기술적으로 가능한 범위이며 동등한 조치는 대통령령의 기준을 충족해야 한다. -/
abbrev safeguards (providesHighImpact equivalentByLaw riskManagement explanation userProtection
    humanOversight documented retained otherDecisions : Prop) : Prop :=
  providesHighImpact → equivalentByLaw ∨
    (riskManagement ∧ explanation ∧ userProtection ∧ humanOversight ∧
      documented ∧ retained ∧ otherDecisions)

/-- 제35조제1항. 고영향 인공지능 제품ㆍ서비스 제공자의 사전 기본권 영향평가 노력 의무. -/
abbrev impactAssessment (providesHighImpactProduct effortsToAssessInAdvance : Prop) : Prop :=
  providesHighImpactProduct → effortsToAssessInAdvance

/-- 제35조제2항. 국가기관등이 고영향 제품ㆍ서비스 이용 시 영향평가를 거친 대상을 우선 고려. -/
abbrev procurement (intendsHighImpactUse prioritizedAssessed : Prop) : Prop :=
  intendsHighImpactUse → prioritizedAssessed

/-- 제36조제1항. 국내 주소ㆍ영업소가 모두 없고 대통령령상 기준에 해당하는 사업자의 의무. -/
abbrev domesticAgent (address office meetsCriteria writtenDesignation reported : Prop) : Prop :=
  ¬ (address ∨ office) ∧ meetsCriteria → writtenDesignation ∧ reported

/-- 제36조제2항. 국내대리인 자신의 국내 주소 또는 영업소 요건. -/
abbrev agentLocation (address office : Prop) : Prop := address ∨ office

/-- 제40조제1항. 각 호에 열거된 조항 위반에 대한 조사 개시 사유. -/
abbrev investigation (discovered suspicion reported complaint : Prop) : Prop :=
  discovered ∨ suspicion ∨ reported ∨ complaint

/-- 제41조. 비공무원 위원과 위탁 업무 종사 임직원에 대한 공무원 의제의 범위. -/
abbrev deemedOfficial (nonOfficialMember entrustedStaff : Prop) (article : Nat) : Prop :=
  ((nonOfficialMember ∨ entrustedStaff) ∧ 129 ≤ article ∧ article ≤ 132) ∨
    (entrustedStaff ∧ article = 127)

/-- 제43조제1항. 제31조제1항 고지, 국내대리인 지정 또는 중지ㆍ시정명령 위반 시 과태료 상한(원). -/
abbrev fine (missedNotice missedDesignation disobeyedOrder : Prop) (won : Nat) : Prop :=
  missedNotice ∨ missedDesignation ∨ disobeyedOrder → won ≤ 30000000

end KoreanLaw.ArtificialIntelligence
