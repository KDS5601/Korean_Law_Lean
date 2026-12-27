import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고등교육법 -/

namespace KoreanLaw.HigherEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제11조제3항. 설치 선언. -/
def «설치».«등록금심의위원회» : Institution .higherEducation :=
  ⟨"등록금심의위원회", "제11조제3항", .required, "각 학교는 등록금을 책정하기 위하여 교직원(사립대학의 경우에는 학교법인이 추천하는 재단인사를 포함한다), 학생, 관련 전문가 등으로 구성되는 등록금심의위원회를 설치ㆍ운영하여야 한다. 이 경우 학생 위원은 전체 위원 정수(定數)의 10분의 3 이상, 구성단위별 위원은 10분의 5 미만이 되도록 하고, 관련 전문가 위원을 선임할 때에는 학칙으로 정하는 바에 따라 학교를 대표하는 측과 학생을 대표하는 측이 협의하여야 한다."⟩

/-- 제11조의2제2항. 설치 선언. -/
def «설치».«기숙사비심의위원회» : Institution .higherEducation :=
  ⟨"기숙사비심의위원회", "제11조의2제2항", .required, "학교는 기숙사비와 관련한 다음 각 호의 사항을 심의하기 위하여 교직원(사립대학의 경우에는 학교법인이 추천하는 재단인사를 포함한다), 학생, 관련 전문가 등으로 구성되는 기숙사비심의위원회를 설치ㆍ운영하여야 한다. 이 경우 전체 위원 정수의 10분의 3 이상을 학생 위원으로 구성하여야 한다.\n1. 기숙사비 책정에 관한 사항\n2. 기숙사비 납부에 관한 사항\n3. 기숙사비 관련 불만의 처리에 관한 사항\n4. 그 밖에 기숙사비에 관한 사항으로서 기숙사비심의위원회에서 필요하다고 인정하는 사항"⟩

/-- 제19조의3제1항. 설치 선언. -/
def «설치».«인권센터» : Institution .higherEducation :=
  ⟨"인권센터", "제19조의3제1항", .required, "학교는 교직원, 학생 등 학교 구성원의 인권 보호 및 권익 향상과 성희롱ㆍ성폭력 피해예방 및 대응을 위하여 인권센터를 설치ㆍ운영하여야 한다."⟩

/-- 제59조의3제1항. 설치 선언. -/
def «설치».«지역혁신대학지원위원회» : Institution .higherEducation :=
  ⟨"지역혁신대학지원위원회", "제59조의3제1항", .required, "제59조의2에 따른 지원 및 지역별 고등교육의 발전 등에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 “시ㆍ도”라 한다)에 지역혁신대학지원위원회(이하 “지역혁신대학지원위원회”라 한다)를 둔다.\n1. 제59조의2에 따른 지역혁신중심 대학지원체계에 관한 사항 중 해당 시ㆍ도에 관한 사항\n2. 제59조의2와 관련된 재원 배분, 성과평가 등에 관한 사항\n3. 제59조의4에 따른 시ㆍ도별 전담기관의 지정 및 지정취소, 설립 등에 관한 사항\n4. 제59조의4에 따른 전담기관의 장의 임면에 관한 사항\n5. 제59조의5에 따른 초광역전담기관의 지정ㆍ설립 및 초광역협업지원위원회의 구성 등 다른 시ㆍ도와의 협업체계 구축에 관한 사항\n6. 제59조의10에 따른 시ㆍ도별 대학에 대한 규제특례의 필요성에 관한 사항\n7. 그 밖에 지역의 고등교육 발전을 위하여 기관 간 협력이 필요하다고 지역혁신대학지원위원회의 위원장이 인정하는 사항"⟩

/-- 제59조의5제4항. 설치 선언. -/
def «설치».«초광역협업지원위원회» : Institution .higherEducation :=
  ⟨"초광역협업지원위원회", "제59조의5제4항", .optional, "제1항에 따른 협업체계의 구축ㆍ운영에 관한 중요한 사항을 심의ㆍ의결하기 위하여 초광역전담기관 소속으로 관계 시ㆍ도, 고등교육기관, 공공기관 및 기업의 장 등으로 구성된 초광역협업지원위원회를 둘 수 있다."⟩

/-- 제59조의6제1항. 설치 선언. -/
def «설치».«대학ㆍ지역 동반성장 지원위원회» : Institution .higherEducation :=
  ⟨"대학ㆍ지역 동반성장 지원위원회", "제59조의6제1항", .required, "지역혁신중심 대학지원체계의 구축 및 지역 고등교육 발전 등에 관한 중요 사항을 심의ㆍ의결하기 위하여 교육부장관 소속으로 대학ㆍ지역 동반성장 지원위원회(이하 “지원위원회”라 한다)를 둔다."⟩

/-- 제59조의6제3항. 설치 선언. -/
def «설치».«전문위원회» : Institution .higherEducation :=
  ⟨"전문위원회", "제59조의6제3항", .optional, "지원위원회가 위임하는 업무를 검토ㆍ조정ㆍ처리하거나 지원위원회의 업무를 효율적으로 수행ㆍ지원하기 위하여 대통령령으로 정하는 바에 따라 분야별로 전문위원회를 둘 수 있다. 이 경우 전문위원회의 심의는 지원위원회의 심의로 볼 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 설립ㆍ경영 주체에 따른 학교 구분. -/
inductive SchoolType where
  | national | municipal | privatelyFounded
  deriving Repr, DecidableEq

/-- 제3조. 국립학교의 설립 유형. -/
abbrev nationalSchool (stateEstablishedAndOperated nationalUniversityCorporationByState : Prop) : Prop :=
  stateEstablishedAndOperated ∨ nationalUniversityCorporationByState

/-- 제4조제1항. 설립기준 구비. -/
abbrev foundingRequirements (intendsToFoundSchool meetsDecreeStandards : Prop) : Prop :=
  intendsToFoundSchool → meetsDecreeStandards

/-- 제4조제2항. 국가 외의 설립자에 대한 인가. -/
abbrev authorization (intendsToFoundSchool state ministerApproval : Prop) : Prop :=
  intendsToFoundSchool ∧ ¬state → ministerApproval

/-- 제5조제1항. 교육부장관의 지도와 감독. -/
abbrev oversight (school ministerGuidance ministerSupervision : Prop) : Prop :=
  school → ministerGuidance ∧ ministerSupervision

/-- 제6조제1항. 학칙을 제정하거나 개정할 수 있는 범위. -/
abbrev regulations (headOrFounder withinLaw mayEnact mayRevise : Prop) : Prop :=
  headOrFounder ∧ withinLaw → mayEnact ∧ mayRevise

/-- 제7조의2제1항. 재정지원에 관한 계획 및 협의ㆍ조정의 주기 중 ‘5년마다’. -/
def intervalYears7a2p1 : Nat := 5

/-- 제7조의2제2항. 재정지원에 관한 계획 및 협의ㆍ조정 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems7a2p2
    (item1 : Prop) -- 고등교육 재정지원의 중장기 투자 목표 및 방향
    (item2 : Prop) -- 고등교육 환경의 변화와 대학의 재정 여건 전망
    (item3 : Prop) -- 학교의 역할 및 특성에 따른 재정지원 배분 방향
    (item4 : Prop) -- 주요 추진과제 및 추진 방법
    (item5 : Prop) -- 고등교육 재정지원 사업의 성과 분석 및 성과관리 계획
    (item6 : Prop) -- 지역균형발전을 위한 재정지원 배분 방향
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제11조제1항. 등록금 및 등록금심의위원회의 수치 요건 ‘2회 이상’. -/
abbrev bound11p1 (times : Nat) : Prop := times ≥ 2

/-- 제11조제8항. 등록금 및 등록금심의위원회의 수치 요건 ‘7일 이내’. -/
abbrev bound11p8 (days : Nat) : Prop := days ≤ 7

/-- 제11조제9항. 등록금 및 등록금심의위원회의 수치 요건 ‘10일 이내’. -/
abbrev bound11p9n1 (days : Nat) : Prop := days ≤ 10

/-- 제11조제9항. 등록금 및 등록금심의위원회의 수치 요건 ‘3년 이상’. -/
abbrev bound11p9n2 (years : Nat) : Prop := years ≥ 3

/-- 제11조의2제1항. 기숙사비 및 기숙사비심의위원회의 수치 요건 ‘2회 이상’. -/
abbrev bound11a2p1 (times : Nat) : Prop := times ≥ 2

/-- 제12조. 학생 자치의 보장과 학칙. -/
abbrev selfGovernment (encouraged protectedActivity organizationByRules operationByRules : Prop) : Prop :=
  encouraged ∧ protectedActivity ∧ organizationByRules ∧ operationByRules

/-- 제13조제1항. 교육상 필요한 징계. -/
abbrev discipline (educationalNeed withinLaw withinSchoolRules headMayDiscipline : Prop) : Prop :=
  educationalNeed ∧ withinLaw ∧ withinSchoolRules → headMayDiscipline

/-- 제13조제2항. 징계 전 의견 진술 기회 등 절차. -/
abbrev dueProcess (intendsToDiscipline opportunityToSpeak appropriateProcess : Prop) : Prop :=
  intendsToDiscipline → opportunityToSpeak ∧ appropriateProcess

/-- 제13조제3항. 명단 확인 당시 재학생에 대한 학칙상 절차와 징계 의무. -/
abbrev mandatoryDiscipline (identifiedUnder34p18 enrolledAtCheck procedureFollowed disciplined : Prop) : Prop :=
  identifiedUnder34p18 ∧ enrolledAtCheck → procedureFollowed ∧ disciplined

/-- 제14조제1항. 각종학교를 제외한 학교의 장. -/
abbrev schoolHead (school miscellaneousSchool president dean : Prop) : Prop :=
  school ∧ ¬miscellaneousSchool → president ∨ dean

/-- 제14조의2제1항. 강사 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem14a2p1
    (item1 : Prop) -- 원격대학(사이버대학은 제외한다)의 강사로서 교육과정 또는 수업의 효율적 운영을 위하여 필요한 경우
    (item2 : Prop) -- 학기 중에 발생한 교원의 6개월 미만의 병가ㆍ출산휴가ㆍ휴직ㆍ파견ㆍ징계ㆍ연구년(6개월 이하) 또는 교원의 직위해제ㆍ퇴직ㆍ면직으로 학기 잔여기간에 대하여 긴급하게 대체할 강사가 필요한 경우
    : Prop :=
  item1 ∨ item2

/-- 제14조의2제1항. 강사의 수치 요건 ‘1년 이상’. -/
abbrev bound14a2p1n1 (years : Nat) : Prop := years ≥ 1

/-- 제14조의2제1항. 강사의 수치 요건 ‘1년 미만’. -/
abbrev bound14a2p1n2 (years : Nat) : Prop := years < 1

/-- 제17조제3항. 겸임교원 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem17p3
    (item1 : Prop) -- 학교 외의 기관에서 발주하는 1년 미만의 연구 또는 산학협력에의 참여를 위하여 겸임교원등을 임용하는 경우
    (item2 : Prop) -- 교육과정 또는 수업의 효율적 운영을 위하여 국가 또는 지방자치단체(제3조에 따른 국립학교 및 공립학교는 제외한다) 및 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관에 정규직으로 근무하는 사람을 겸임교원등으로 임용하는 경우
    : Prop :=
  item1 ∨ item2

/-- 제17조제3항. 겸임교원 등의 수치 요건 ‘1년 미만’. -/
abbrev bound17p3 (years : Nat) : Prop := years < 1

/-- 제19조의2제2항. 대학평의원회의 설치 등의 수치 요건 ‘11명 이상’. -/
abbrev bound19a2p2 (persons : Nat) : Prop := persons ≥ 11

/-- 제19조의2제4항. 대학평의원회의 설치 등의 임기 연수. -/
def termYears19a2p4 : Nat := 2

/-- 제20조제1항. 학년도와 학칙에 따른 예외. -/
abbrev academicYear (marchFirstToEndOfFollowingFebruary operationalNeed differentlySetByRules : Prop) : Prop :=
  marchFirstToEndOfFollowingFebruary ∨ (operationalNeed ∧ differentlySetByRules)

/-- 제23조제1항. 학점의 인정 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem23p1
    (item1 : Prop) -- 국내외의 다른 학교에서 학점을 취득한 경우
    (item2 : Prop) -- 「평생교육법」 제31조제4항, 제32조 또는 제33조제3항에 따른 전문대학 또는 대학졸업자와 동등한 학력ㆍ학위가 인정되는 평생교육시설에서 학점을 취득한 경우
    (item3 : Prop) -- 국내외의 고등학교와 국내의 제2조 각 호의 학교(다른 법률에 따라 설립된 고등교육기관을 포함한다)에서 대학교육과정에 상당하는 교과목을 이수한 경우
    (item4 : Prop) -- 「병역법」 제73조제2항에 따라 입영 또는 복무로 인하여 휴학 중인 사람이 원격수업을 수강하여 학점을 취득한 경우
    (item5 : Prop) -- 「학점인정 등에 관한 법률」 제7조제1항 또는 제2항에 따라 교육부장관으로부터 학점을 인정받은 경우
    (item6 : Prop) -- 국내외의 다른 학교ㆍ연구기관 또는 산업체 등에서 학습ㆍ연구ㆍ실습한 사실이 인정되거나 산업체에서 근무한 사실이 인정되는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조의2. 편입학 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem23a2
    (item1 : Prop) -- 국내외 학교에서 취득한 학점
    (item2 : Prop) -- 「학점인정 등에 관한 법률」에 따라 취득한 학점
    (item3 : Prop) -- 「평생교육법」에 따라 취득한 학점
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의4. 휴학 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem23a4
    (item1 : Prop) -- 「병역법」 제73조제1항에 따른 입영 또는 복무
    (item2 : Prop) -- 신체ㆍ정신상의 장애로 장기 요양
    (item3 : Prop) -- 12세 이하 또는 초등학교 6학년 이하의 자녀(자녀의 신체ㆍ정신상의 장애로 장기 요양이 필요한 경우에는 16세 이하 또는 고등학교 1학년 이하의 자녀를 말한다)를 양육하기 위하여 필요하거나 여학생이 임신 또는 출산하게 된 때
    (item4 : Prop) -- 그 밖에 학칙으로 정하는 사유
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제5항제1호. 중대한 부정행위의 네 가지 유형. -/
abbrev seriousMisconduct (deviceMisuse impersonation leakedExam comparableDesignatedAct : Prop) : Prop :=
  deviceMisuse ∨ impersonation ∨ leakedExam ∨ comparableDesignatedAct

/-- 제34조제5항. 법률 제22139호 부칙 제2조 적용 대상인 부정행위자의 시험 무효 및 응시정지.
단서의 정지 면제, 제1호와 제2호의 분류를 입력으로 받는다. -/
inductive Misconduct where
  | exempt | serious | otherDesignated
  deriving DecidableEq, Repr

/-- 제34조제5항. 부정행위 유형에 따른 시험 무효와 정지 연수. -/
abbrev sanction (kind : Misconduct) (examInvalid : Prop) (years : Nat) : Prop :=
  examInvalid ∧ years = (match kind with
    | .exempt => 0
    | .serious => 10
    | .otherDesignated => 1)

/-- 제34조제6항. 제5항의 정지기간은 시험 시행일이 속한 연도의 다음 연도부터 센다. -/
abbrev suspended (examYear years targetYear : Nat) : Prop :=
  examYear < targetYear ∧ targetYear ≤ examYear + years

/-- 제34조제7항. 학생의 선발방법 등의 수치 요건 ‘20시간 이내’. -/
abbrev bound34p7 (hours : Nat) : Prop := hours ≤ 20

/-- 제34조제17항. 정지 대상자의 입학전형 응시 및 입학 금지에는 시험 연도도 포함된다. -/
abbrev admissionBar (listedAndSuspended : Prop) (examYear years targetYear : Nat) : Prop :=
  listedAndSuspended ∧ (targetYear = examYear ∨ suspended examYear years targetYear)

/-- 제34조의5제1항. 대학입학 전형계획의 공표 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem34a5p1
    (item1 : Prop) -- 제34조제3항에 따라 교육부장관이 시행하는 시험의 기본방향 및 과목, 평가방법, 출제형식
    (item2 : Prop) -- 해당 입학연도에 학생이 대학에 지원할 수 있는 총 횟수
    (item3 : Prop) -- 그 밖에 대학 입학과 관련한 것으로서 교육부장관이 필요하다고 인정하는 사항
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의5제3항. 대학입학 전형계획의 공표의 수치 요건 ‘6개월 전까지’. -/
abbrev bound34a5p3 (months : Nat) : Prop := months ≥ 6

/-- 제34조의5제4항. 대학입학 전형계획의 공표의 수치 요건 ‘10개월 전까지’. -/
abbrev bound34a5p4 (months : Nat) : Prop := months ≥ 10

/-- 제59조의4제1항. 전담기관의 지정ㆍ설립 등의 수치 요건 ‘30일 이내’. -/
abbrev bound59a4p1 (days : Nat) : Prop := days ≤ 30

/-- 제59조의5제2항. 지역 간의 협업의 수치 요건 ‘30일 이내’. -/
abbrev bound59a5p2 (days : Nat) : Prop := days ≤ 30

/-- 제59조의7제1항. 지원위원회의 구성 및 운영의 수치 요건 ‘40명 이내’. -/
abbrev bound59a7p1 (persons : Nat) : Prop := persons ≤ 40

/-- 제59조의7제6항. 지원위원회의 구성 및 운영의 임기 연수. -/
def termYears59a7p6 : Nat := 2

/-- 제59조의10제2항. 규제특례의 수치 요건 ‘30일 이내’. -/
abbrev bound59a10p2 (days : Nat) : Prop := days ≤ 30

/-- 제59조의10제3항. 규제특례의 수치 요건 ‘90일 이내’. -/
abbrev bound59a10p3 (days : Nat) : Prop := days ≤ 90

/-- 제59조의10제9항. 규제특례의 수치 요건 ‘4년 이내’. -/
abbrev bound59a10p9 (years : Nat) : Prop := years ≤ 4

/-- 제59조의11제5항. 규제특례의 관리 및 감독 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem59a11p5
    (item1 : Prop) -- 규제특례의 목적을 달성할 수 없거나 달성할 수 없을 것이 예상되는 경우
    (item2 : Prop) -- 규제특례가 심각한 부작용을 유발하는 경우
    (item3 : Prop) -- 그 밖에 대통령령으로 정하는 사유가 있는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조의12제1항. 규제특례의 연장 등의 수치 요건 ‘2년 이내’. -/
abbrev bound59a12p1n1 (years : Nat) : Prop := years ≤ 2

/-- 제59조의12제1항. 규제특례의 연장 등의 수치 요건 ‘2년 이내’. -/
abbrev bound59a12p1n2 (years : Nat) : Prop := years ≤ 2

/-- 제59조의12제2항. 규제특례의 연장 등의 수치 요건 ‘2개월 전까지’. -/
abbrev bound59a12p2 (months : Nat) : Prop := months ≥ 2

/-- 제59조의12제3항. 규제특례의 연장 등의 수치 요건 ‘2개월 전까지’. -/
abbrev bound59a12p3 (months : Nat) : Prop := months ≥ 2

/-- 제62조제1항. 학교 등의 폐쇄 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem62p1
    (item1 : Prop) -- 학교의 장이나 설립자ㆍ경영자가 고의나 중대한 과실(過失)로 이 법 또는 이 법에 따른 명령을 위반한 경우
    (item2 : Prop) -- 학교의 장이나 설립자ㆍ경영자가 같은 사유로 이 법 또는 그 밖의 교육 관계 법령에 따른 교육부장관의 명령을 3회 이상 위반한 경우
    (item3 : Prop) -- 휴가기간을 제외하고 계속하여 3개월 이상 수업을 하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조제1항. 벌칙의 수치 요건 ‘5년 이하’. -/
abbrev bound64p1 (years : Nat) : Prop := years ≤ 5

/-- 제64조제2항. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem64p2
    (item1 : Prop) -- 제4조제2항에 따른 학교설립인가나 제24조에 따른 분교설치인가를 받지 아니하고 학교의 명칭을 사용하거나 학생을 모집하여 시설을 사실상 학교의 형태로 운영하는 자
    (item2 : Prop) -- 제4조제3항을 위반하여 폐지인가나 변경인가를 받지 아니한 자
    (item3 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 제4조제2항에 따른 학교의 설립인가나 제4조제3항에 따른 폐지인가 또는 변경인가를 받거나 제24조에 따른 분교설치인가를 받은 자
    (item4 : Prop) -- 제34조의2제4항(같은 조 제5항에서 준용하는 경우를 포함한다)을 위반하여 입학전형에 응시한 학생과 특수한 관계에 있음을 인지하였음에도 평가결과에 개입할 목적으로 이를 대학의 장에게 알리지 아니한 자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제64조제2항. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound64p2 (years : Nat) : Prop := years ≤ 3

/-- 제64조제3항. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem64p3
    (item1 : Prop) -- 제33조와 제57조에 해당되지 아니한 사람에게 입학을 허가한 자
    (item1a2 : Prop) -- 제34조제13항을 위반하여 교육부장관의 승인을 받지 아니하고 사교육과 관련한 영리행위를 한 자
    (item2 : Prop) -- 제35조제1항(제59조제4항에서 준용하는 경우를 포함한다)부터 제5항까지, 제50조제1항(제59조제4항에서 준용하는 경우를 포함한다), 제54조제1항ㆍ제2항 또는 제58조제1항ㆍ제2항을 위반하여 학위를 수여한 자
    (item3 : Prop) -- 제60조제1항에 따른 시정 명령이나 변경 명령을 위반한 자
    (item4 : Prop) -- 제62조제1항에 따른 학교 폐쇄 명령을 위반한 자
    : Prop :=
  item1 ∨ item1a2 ∨ item2 ∨ item3 ∨ item4

/-- 제64조제3항. 벌칙의 수치 요건 ‘1년 이하’. -/
abbrev bound64p3 (years : Nat) : Prop := years ≤ 1

end KoreanLaw.HigherEducation
