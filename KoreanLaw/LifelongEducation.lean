import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 평생교육법 -/

namespace KoreanLaw.LifelongEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«평생교육» : LegalTerm .lifelongEducation :=
  ⟨"평생교육", "제2조제1호", "\"평생교육\"이란 학교의 정규교육과정을 제외한 학력보완교육, 성인 문해교육, 직업능력 향상교육, 성인 진로개발역량 향상교육, 인문교양교육, 문화예술교육, 시민참여교육 등을 포함하는 모든 형태의 조직적인 교육활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«평생교육기관» : LegalTerm .lifelongEducation :=
  ⟨"평생교육기관", "제2조제2호", "\"평생교육기관\"이란 다음 각 목의 어느 하나에 해당하는 시설ㆍ법인 또는 단체를 말한다.\n가. 이 법에 따라 인가ㆍ등록ㆍ신고된 시설ㆍ법인 또는 단체\n나. 「학원의 설립ㆍ운영 및 과외교습에 관한 법률」에 따른 학원 중 학교교과교습학원을 제외한 평생직업교육을 실시하는 학원\n다. 그 밖에 다른 법령에 따라 평생교육을 주된 목적으로 하는 시설 ㆍ법인 또는 단체"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«문해교육» : LegalTerm .lifelongEducation :=
  ⟨"문해교육", "제2조제3호", "\"문해교육\"이란 일상생활을 영위하는데 필요한 문자해득(文字解得)능력을 포함한 사회적ㆍ문화적으로 요청되는 기초생활능력 등을 갖출 수 있도록 하는 조직화된 교육프로그램을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«평생교육사업» : LegalTerm .lifelongEducation :=
  ⟨"평생교육사업", "제2조제4호", "\"평생교육사업\"이란 국가 및 지방자치단체가 국민과 주민의 평생교육을 위하여 예산 또는 기금으로 조직적인 교육활동을 직ㆍ간접적으로 지원하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«평생교육이용권» : LegalTerm .lifelongEducation :=
  ⟨"평생교육이용권", "제2조제5호", "\"평생교육이용권\" 이란 평생교육프로그램을 이용할 수 있도록 금액이 기재(전자적 또는 자기적 방법에 따른 기록을 포함한다)된 증표를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«성인 진로개발역량 향상교육» : LegalTerm .lifelongEducation :=
  ⟨"성인 진로개발역량 향상교육", "제2조제6호", "\"성인 진로개발역량 향상교육\"(이하 \"성인 진로교육\"이라 한다)이란 성인이 자신에게 적합한 직업을 찾고 진로를 인식ㆍ탐색ㆍ준비ㆍ결정 및 관리할 수 있도록 진로수업ㆍ진로심리검사ㆍ진로상담ㆍ진로정보ㆍ진로체험 및 취업지원 등을 제공하는 활동을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«평생교육진흥위원회» : Institution .lifelongEducation :=
  ⟨"평생교육진흥위원회", "제10조제1항", .required, "평생교육진흥정책에 관한 주요사항을 심의하기 위하여 교육부장관 소속으로 평생교육진흥위원회(이하 \"진흥위원회\"라 한다)를 둔다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«시ㆍ도평생교육협의회» : Institution .lifelongEducation :=
  ⟨"시ㆍ도평생교육협의회", "제12조제1항", .required, "시행계획의 수립ㆍ시행에 필요한 사항을 심의하기 위하여 시ㆍ도지사 소속으로 시ㆍ도평생교육협의회(이하 \"시ㆍ도협의회\"라 한다)를 둔다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ자치구평생교육협의회» : Institution .lifelongEducation :=
  ⟨"시ㆍ군ㆍ자치구평생교육협의회", "제14조제1항", .required, "시ㆍ군 및 자치구에는 지역주민을 위한 평생교육의 실시와 관련되는 사업간 조정 및 유관기관 간 협력 증진을 위하여 시ㆍ군ㆍ자치구평생교육협의회(이하 \"시ㆍ군ㆍ구협의회\"라 한다)를 둔다."⟩

/-- 제15조제2항. 설치 선언. -/
def «설치».«전국평생학습도시협의회» : Institution .lifelongEducation :=
  ⟨"전국평생학습도시협의회", "제15조제2항", .optional, "제1항에 따른 평생학습도시 간의 연계ㆍ협력 및 정보교류의 증진을 위하여 전국평생학습도시협의회를 둘 수 있다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«국가평생교육진흥원» : Institution .lifelongEducation :=
  ⟨"국가평생교육진흥원", "제19조제1항", .required, "국가는 평생교육진흥과 관련된 업무를 지원하기 위하여 국가평생교육진흥원(이하 \"진흥원\"이라 한다)을 설립한다."⟩

/-- 제20조제3항. 설치 선언. -/
def «설치».«전국시ㆍ도평생교육진흥원협의회» : Institution .lifelongEducation :=
  ⟨"전국시ㆍ도평생교육진흥원협의회", "제20조제3항", .optional, "제1항에 따른 시ㆍ도평생교육진흥원 간의 연계ㆍ정보교류 및 사업의 공동 추진을 위하여 전국시ㆍ도평생교육진흥원협의회를 둘 수 있다."⟩

/-- 제39조의2제1항. 설치 선언. -/
def «설치».«국가문해교육센터» : Institution .lifelongEducation :=
  ⟨"국가문해교육센터", "제39조의2제1항", .required, "국가는 문해교육의 활성화를 위하여 진흥원에 국가문해교육센터를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 기회의 균등. -/
abbrev opportunity (citizen equalAccess : Prop) : Prop := citizen → equalAccess

/-- 제4조제2항. 자유로운 참여 및 자발적 학습. -/
abbrev participation (freeParticipation voluntaryLearning : Prop) : Prop :=
  freeParticipation ∧ voluntaryLearning

/-- 제4조제3항. 편견 선전 수단으로 이용 금지. -/
abbrev neutrality (politicalPropaganda personalBiasPropaganda : Prop) : Prop :=
  ¬(politicalPropaganda ∨ personalBiasPropaganda)

/-- 제4조제4항. 이수자에 대한 상응하는 사회적 대우. -/
abbrev recognition (completedQualifyingCourse correspondingRecognition : Prop) : Prop :=
  completedQualifyingCourse → correspondingRecognition

/-- 제6조. 교육과정 등의 결정과 학습자 필요ㆍ실용성 존중. -/
abbrev curriculum (specialProvision determinedByProvider respectsNeeds respectsPracticality : Prop) : Prop :=
  ¬specialProvision → determinedByProvider ∧ respectsNeeds ∧ respectsPracticality

/-- 제7조제1항. 공공시설 이용 허용 범위. -/
abbrev facilityUse (provider lifelongEducationPurpose noInterference meetsLaw mayUse : Prop) : Prop :=
  provider ∧ lifelongEducationPurpose ∧ noInterference ∧ meetsLaw → mayUse

/-- 제7조제2항. 공공시설 관리자의 이용 허용 의무. -/
abbrev managerDuty (withinParagraphOne specialReason managerAllowsUse : Prop) : Prop :=
  withinParagraphOne ∧ ¬specialReason → managerAllowsUse

/-- 제9조제1항. 교육부장관의 기본계획 수립 주기. -/
abbrev plan (established : Prop) (years : Nat) : Prop := years = 5 ∧ established

/-- 제9조제2항. 평생교육진흥기본계획의 수립 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems9p2
    (item1 : Prop) -- 평생교육진흥의 중ㆍ장기 정책목표 및 기본방향에 관한 사항
    (item2 : Prop) -- 평생교육의 기반구축 및 활성화에 관한 사항
    (item3 : Prop) -- 평생교육진흥을 위한 투자확대 및 소요재원에 관한 사항
    (item4 : Prop) -- 평생교육진흥정책에 대한 분석 및 평가에 관한 사항
    (item7 : Prop) -- 그 밖에 평생교육진흥을 위하여 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item7

/-- 제10조제3항. 평생교육진흥위원회의 설치의 수치 요건 ‘20인 이내’. -/
abbrev bound10p3 (persons : Nat) : Prop := persons ≤ 20

/-- 제11조제1항. 시행계획의 수립ㆍ시행 및 시ㆍ도지사의 협의. -/
abbrev implementation (agencyHead governor annualPlan implemented consultedEducationSuperintendent : Prop) : Prop :=
  ((agencyHead ∨ governor) → annualPlan ∧ implemented) ∧
  (governor → consultedEducationSuperintendent)

/-- 제12조제2항. 시ㆍ도평생교육협의회의 수치 요건 ‘20인 이내’. -/
abbrev bound12p2 (persons : Nat) : Prop := persons ≤ 20

/-- 제14조제2항. 시ㆍ군ㆍ자치구평생교육협의회의 수치 요건 ‘12인 이내’. -/
abbrev bound14p2 (persons : Nat) : Prop := persons ≤ 12

/-- 제16조제1항. 경비보조 및 지원 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem16p1
    (item1 : Prop) -- 평생교육기관의 설치ㆍ운영
    (item2 : Prop) -- 제24조에 따른 평생교육사의 양성 및 배치
    (item3 : Prop) -- 평생교육프로그램의 개발(온라인 기반의 평생교육프로그램의 개발을 포함한다)
    (item4 : Prop) -- 「초ㆍ중등교육법」 및 「고등교육법」에 따른 각급학교의 장의 평생교육과정의 운영
    (item5 : Prop) -- 제16조의2에 따른 평생교육이용권의 발급 등 국민의 평생교육의 참여에 따른 비용의 지원
    (item6 : Prop) -- 그 밖에 국민의 평생교육 참여를 촉진하기 위하여 수행하는 사업 등
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제19조제5항. 국가평생교육진흥원 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems19p5
    (item1 : Prop) -- 목적
    (item2 : Prop) -- 명칭
    (item3 : Prop) -- 주된 사무소의 소재지
    (item4 : Prop) -- 사업에 관한 사항
    (item5 : Prop) -- 임원 및 직원에 관한 주요 사항
    (item6 : Prop) -- 이사회에 관한 사항
    (item7 : Prop) -- 재산 및 회계에 관한 사항
    (item8 : Prop) -- 정관의 변경에 관한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제23조제4항. 학습계좌 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem23p4
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 평가인정을 받은 경우
    (item2 : Prop) -- 제2항에 따라 평가인정 받은 내용을 위반하여 학습과정을 운영한 경우
    (item3 : Prop) -- 제2항에 따른 평가인정의 기준에 이르지 못하게 된 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 평생교육사 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24p1
    (item1 : Prop) -- 「고등교육법」 제2조에 따른 학교(이하 "대학"이라 한다) 또는 이와 같은 수준 이상의 학력이 있다고 인정되는 기관에서 교육부령으로 정하는 평생교육 관련 교과목을 일정 학점 이상 이수하고 학위를 취득한 사람
    (item2 : Prop) -- 「학점인정 등에 관한 법률」 제3조제1항에 따라 평가인정을 받은 학습과정을 운영하는 교육훈련기관(이하 "학점은행기관"이라 한다)에서 교육부령으로 정하는 평생교육 관련 교과목을 일정 학점 이상 이수하고 학위를 취득한 사람
    (item3 : Prop) -- 대학을 졸업한 사람 또는 이와 같은 수준 이상의 학력이 있다고 인정되는 사람으로서 대학 또는 이와 같은 수준 이상의 학력이 있다고 인정되는 기관, 제25조에 따른 평생교육사 양성기관, 학점은행기관에서 교육부령으로 정하는 평생교육 관련 교과목을 일정 학점 이상 이수한 사람
    (item4 : Prop) -- 그 밖에 대통령령으로 정하는 자격요건을 갖춘 사람
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제3항. 평생교육사 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24p3
    (item1 : Prop) -- 제24조의2에 따라 자격이 취소된 후 그 자격이 취소된 날부터 3년이 지나지 아니한 사람(제28조제2항제1호에 해당하여 자격이 취소된 경우는 제외한다)
    (item2 : Prop) -- 제28조제2항제1호부터 제5호까지의 어느 하나에 해당하는 사람
    : Prop :=
  item1 ∨ item2

/-- 제24조의2. 평생교육사의 자격취소 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24a2
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 평생교육사의 자격을 취득한 경우
    (item2 : Prop) -- 다른 사람에게 평생교육사의 명의를 사용하게 한 경우
    (item3 : Prop) -- 제24조제3항제2호의 결격사유에 해당하게 된 경우
    (item4 : Prop) -- 제24조제5항을 위반하여 자격증을 빌려준 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조의2제1항. 실태조사의 주기 중 ‘3년마다’. -/
def intervalYears26a2p1 : Nat := 3

/-- 제28조제2항. 평생교육기관의 설치자 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem28p2
    (item1 : Prop) -- 피성년후견인 또는 피한정후견인
    (item2 : Prop) -- 금고 이상의 실형을 선고받고 그 집행이 종료(집행이 종료된 것으로 보는 경우를 포함한다)되거나 집행이 면제된 날부터 3년이 지나지 아니한 자
    (item3 : Prop) -- 금고 이상의 형의 집행유예를 선고받고 그 유예기간 중에 있는 자
    (item4 : Prop) -- 법원의 판결 또는 다른 법률에 따라 자격이 정지 또는 상실된 자
    (item5 : Prop) -- 제42조에 따라 인가 또는 등록이 취소되거나 평생교육과정이 폐쇄된 후 3년이 지나지 아니한 자
    (item6 : Prop) -- 임원 중 제1호부터 제5호까지의 어느 하나에 해당하는 자가 있는 법인
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조제4항. 평생교육기관의 설치자 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem28p4
    (item1 : Prop) -- 제42조에 따라 평생교육시설의 설치인가 또는 등록이 취소되거나 평생교육과정이 폐쇄 또는 운영정지된 경우
    (item2 : Prop) -- 평생교육기관의 설치ㆍ운영자가 교습을 할 수 없게 된 경우
    (item3 : Prop) -- 학습자가 본인의 의사로 학습을 포기한 경우
    (item4 : Prop) -- 그 밖에 학습자 보호를 위하여 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항. 사내대학ㆍ대학원형태의 평생교육시설 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem32p1
    (item1 : Prop) -- 대통령령으로 정하는 규모 이상의 사업장(공동으로 참여하는 사업장도 포함한다)의 경영자
    (item2 : Prop) -- 「산업입지 및 개발에 관한 법률」에 따라 설립된 산업단지 입주기업의 연합체(이하 "산업단지 기업연합체"라 한다). 이 경우 산업단지 기업연합체는 제1호에서 대통령령으로 정하는 규모 이상이어야 한다.
    (item3 : Prop) -- 「산업발전법」 제12조제2항에 따라 구성된 산업부문별 인적자원개발협의체(이하 "산업별 협의체"라 한다). 이 경우 산업별 협의체는 제1호에서 대통령령으로 정하는 규모 이상이어야 한다.
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제2항. 사내대학ㆍ대학원형태의 평생교육시설 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem32p2
    (item1 : Prop) -- 해당 사업장 또는 산업단지 기업연합체에 속한 사업장에 고용된 종업원 및 대통령령으로 정하는 채용후보자
    (item2 : Prop) -- 해당 사업장 또는 산업단지 기업연합체에 속한 사업장에서 일하는 다른 업체의 종업원 및 대통령령으로 정하는 채용후보자
    (item3 : Prop) -- 해당 사업장 또는 산업단지 기업연합체에 속한 사업장과 하도급 관계에 있는 업체 또는 부품ㆍ재료 공급 등을 통하여 해당 사업장 또는 산업단지 기업연합체에 속한 사업장과 협력관계에 있는 업체의 종업원 및 대통령령으로 정하는 채용후보자
    (item4 : Prop) -- 해당 사업장 또는 산업단지 기업연합체에 속한 사업장과 동종 업종 또는 관련 분야에 속하는 업체의 종업원 및 대통령령으로 정하는 채용후보자
    (item5 : Prop) -- 산업별 협의체의 해당 업종 또는 관련 분야에 속하는 업체의 종업원 및 대통령령으로 정하는 채용후보자
    (item6 : Prop) -- 「중소기업기본법」 제2조에 따른 중소기업 중 사내대학ㆍ대학원형태의 평생교육시설의 장이 직무 교육 필요성 등을 고려하여 필요하다고 인정하는 업종 또는 분야에 속하는 업체의 종업원
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조의2제1항. 평생교육시설의 공시대상정보 등의 수치 요건 ‘1회 이상’. -/
abbrev bound34a2p1 (times : Nat) : Prop := times ≥ 1

/-- 제34조의2제2항. 평생교육시설의 공시대상정보 등의 수치 요건 ‘1회 이상’. -/
abbrev bound34a2p2 (times : Nat) : Prop := times ≥ 1

/-- 제34조의2제3항. 평생교육시설의 공시대상정보 등의 수치 요건 ‘1회 이상’. -/
abbrev bound34a2p3 (times : Nat) : Prop := times ≥ 1

/-- 제38조의3제1항. 신고 등의 처리절차의 수치 요건 ‘20일 이내’. -/
abbrev bound38a3p1 (days : Nat) : Prop := days ≤ 20

/-- 제38조의3제2항. 신고 등의 처리절차의 수치 요건 ‘10일 이내’. -/
abbrev bound38a3p2 (days : Nat) : Prop := days ≤ 10

/-- 제41조제2항. 학점, 학력 등의 인정 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem41p2
    (item1 : Prop) -- 각급학교 또는 평생교육시설에서 각종 교양과정 또는 자격취득에 필요한 과정을 이수한 사람
    (item2 : Prop) -- 산업체 등에서 일정한 교육을 받은 후 사내인정자격을 취득한 사람
    (item3 : Prop) -- 국가ㆍ지방자치단체ㆍ각급학교ㆍ산업체 또는 민간단체 등이 실시하는 능력측정검사를 통하여 자격을 인정받은 사람
    (item4 : Prop) -- 「무형유산의 보전 및 진흥에 관한 법률」에 따라 인정된 국가무형유산의 보유자와 그 전수교육을 받은 사람
    (item5 : Prop) -- 대통령령으로 정하는 시험에 합격한 사람
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조제1항. 행정처분 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem42p1
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 인가를 받거나 등록 또는 신고한 경우
    (item2 : Prop) -- 인가 또는 등록 시의 기준에 미달하게 된 경우
    (item3 : Prop) -- 평생교육시설을 부정한 방법으로 관리ㆍ운영한 경우
    (item4 : Prop) -- 제28조제2항 각 호의 어느 하나의 결격사유에 해당하는 경우
    (item5 : Prop) -- 제34조의2제5항에 따른 시정 또는 변경 명령을 받고도 정당한 사유 없이 지정된 기간 내에 이행하지 아니한 경우
    (item6 : Prop) -- 제38조의2를 위반하여 변경인가를 받지 아니하거나 변경등록ㆍ변경신고를 하지 아니하고 평생교육시설을 변경하여 운영한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제42조제1항. 행정처분의 수치 요건 ‘1년 이내’. -/
abbrev bound42p1 (years : Nat) : Prop := years ≤ 1

/-- 제42조제2항. 행정처분의 수치 요건 ‘1개월 이상’. -/
abbrev bound42p2 (months : Nat) : Prop := months ≥ 1

/-- 제42조의2제3항. 지도ㆍ감독 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem42a2p3
    (item1 : Prop) -- 평생교육이용권의 발급 및 사용의 적정성 여부 확인을 위하여 필요한 경우
    (item2 : Prop) -- 그 밖에 평생교육이용권 사업 수행을 위하여 필요한 경우로서 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2

/-- 제43조. 청문 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem43
    (item1 : Prop) -- 제24조의2에 따른 평생교육사 자격의 취소
    (item2 : Prop) -- 제42조제1항에 따른 인가 또는 등록의 취소
    : Prop :=
  item1 ∨ item2

/-- 제45조의2. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem45a2
    (item1 : Prop) -- 제31조제8항에 따라 준용되는 「사립학교법」 제28조를 위반한 경우
    (item2 : Prop) -- 제31조제8항에 따라 준용되는 「사립학교법」 제29조제6항을 위반한 경우
    : Prop :=
  item1 ∨ item2

/-- 제45조의2. 벌칙의 수치 요건 ‘2년 이하’. -/
abbrev bound45a2 (years : Nat) : Prop := years ≤ 2

/-- 제45조의3. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem45a3
    (item1 : Prop) -- 거짓 또는 그 밖의 부정한 방법으로 평생교육이용권을 발급받거나 다른 사람으로 하여금 평생교육이용권을 발급받게 한 자
    (item2 : Prop) -- 제16조의3제3항을 위반하여 평생교육이용권을 판매ㆍ대여하거나 부정한 방법으로 사용한 자
    (item3 : Prop) -- 제24조제5항을 위반하여 자격증을 빌려주거나 빌린 사람 또는 이를 알선한 사람
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조의3. 벌칙의 수치 요건 ‘1년 이하’. -/
abbrev bound45a3 (years : Nat) : Prop := years ≤ 1

/-- 제46조제1항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem46p1
    (item1 : Prop) -- 제16조의3제2항을 위반하여 정당한 사유 없이 평생교육 프로그램의 제공을 거부한 자
    (item2 : Prop) -- 제18조제2항을 위반하여 자료를 제출하지 아니하거나 거짓의 자료를 제출한 자
    (item3 : Prop) -- 제28조제4항을 위반하여 학습비 반환 등의 조치를 하지 아니한 자
    (item4 : Prop) -- 제32조제5항, 제33조제2항ㆍ제3항, 제35조제2항, 제36조제3항, 제37조제3항 및 제38조제3항에 따른 신고를 게을리한 자
    (item5 : Prop) -- 제42조제2항에 따른 명령을 위반한 평생교육시설 또는 설치자
    (item6 : Prop) -- 제45조를 위반하여 유사 명칭을 사용한 자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

end KoreanLaw.LifelongEducation
