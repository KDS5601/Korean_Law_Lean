/-! 여러 법령에서 공통으로 쓰는 조문 식별자와 정족수 계산. -/

namespace KoreanLaw

inductive Code where
  | constitution | civil | criminal | commercial
  | civilProcedure | criminalProcedure | administrative
  | october27 | itaewon | report112 | rescue119
  | emergency119 | flightDecember29 | veterans1959 | dismissal1980
  | soloEnterprise | pyeongChang2018
  | administrativeProcedure | administrativeAppeals | administrativeLitigation
  | administrativeInvestigation | publicOrder | civilExecution
  | nonContentious | courtOrganization | nationalTaxes
  | localTaxes
  | nationality | constitutionalCourt | nationalAssembly
  | governmentOrganization | localAutonomy | nationalOfficials
  | localOfficials | petition | informationDisclosure
  | personalInformation
  | promulgation | genderEquality | administrativeRegulation
  | civilPetitions | electronicGovernment | publicRecords
  | publicData | governmentEvaluation | statistics
  | stateCompensation | legalAid | civilConciliation
  | arbitration | familyLitigation | privateInternational
  | familyRegistration | realEstateRegistration | commercialRegistration
  | courtDeposit | residentRegistration | nationalFinance
  | localFinance | nationalAccounting | localAccounting
  | nationalContracts | localContracts | laborStandards
  | employmentPolicy | laborRelations | minimumWage
  | socialSecurity | socialWelfare | healthcare
  | healthInsurance | education | healthyFamily
  | higherEducation | lifelongEducation | culture
  | koreanLanguage | consumers | smallEnterprises
  | cooperatives | scienceTechnology | intelligentInformatization
  | electronicDocuments | nationalTerritory | waterManagement
  | internationalDevelopment | architecture
  | healthScreening | supplyChains | policeWelfare
  | tourism | spatialData | veteransPolicy
  | heritage | standards | safetyEducation
  | leisure | militaryMeals | militaryWelfare
  | militaryService | workerWelfare | remoteEducation
  | culturalIndustry | civilDefense | communications
  | charges | forestry | lifeSafety
  | firefighterWelfare | fisheries | sports
  | foodSafety | violencePrevention | film
  | population | humanResources | qualifications
  | volunteering | overseasKoreans | foreignResidents
  | electricityIndustry | telecommunications | productSafety
  | housing | infrastructure | intellectualProperty
  | truthCommission | railways | youngAdults
  | koreanWave | maritimeSafety | oceanPolicy
  | museums | disability | olderPersons
  | publicHealth | youthProtection
  | environmentalPolicy | fireServices | constructionIndustry
  | sustainableDevelopment | youth | agriculture
  | carbonNeutrality | microEnterprises | artificialIntelligence
  | dataIndustry
  deriving Repr, DecidableEq, BEq, Inhabited

def Code.all : List Code :=
  [.constitution, .civil, .criminal, .commercial, .civilProcedure, .criminalProcedure, .administrative,
    .october27, .itaewon, .report112, .rescue119, .emergency119,
    .flightDecember29, .veterans1959, .dismissal1980, .soloEnterprise, .pyeongChang2018,
    .administrativeProcedure, .administrativeAppeals, .administrativeLitigation,
    .administrativeInvestigation, .publicOrder, .civilExecution,
    .nonContentious, .courtOrganization, .nationalTaxes,
    .localTaxes,
    .nationality, .constitutionalCourt, .nationalAssembly,
    .governmentOrganization, .localAutonomy, .nationalOfficials,
    .localOfficials, .petition, .informationDisclosure,
    .personalInformation,
    .promulgation, .genderEquality, .administrativeRegulation,
    .civilPetitions, .electronicGovernment, .publicRecords,
    .publicData, .governmentEvaluation, .statistics,
    .stateCompensation, .legalAid, .civilConciliation,
    .arbitration, .familyLitigation, .privateInternational,
    .familyRegistration, .realEstateRegistration, .commercialRegistration,
    .courtDeposit, .residentRegistration, .nationalFinance,
    .localFinance, .nationalAccounting, .localAccounting,
    .nationalContracts, .localContracts, .laborStandards,
    .employmentPolicy, .laborRelations, .minimumWage,
    .socialSecurity, .socialWelfare, .healthcare,
    .healthInsurance, .education, .healthyFamily,
    .higherEducation, .lifelongEducation, .culture,
    .koreanLanguage, .consumers, .smallEnterprises,
    .cooperatives, .scienceTechnology, .intelligentInformatization,
    .electronicDocuments, .nationalTerritory, .waterManagement,
    .internationalDevelopment, .architecture,
    .healthScreening, .supplyChains, .policeWelfare, .tourism,
    .spatialData, .veteransPolicy, .heritage, .standards,
    .safetyEducation, .leisure, .militaryMeals, .militaryWelfare,
    .militaryService, .workerWelfare, .remoteEducation, .culturalIndustry,
    .civilDefense, .communications, .charges, .forestry,
    .lifeSafety, .firefighterWelfare, .fisheries, .sports,
    .foodSafety, .violencePrevention, .film, .population,
    .humanResources, .qualifications, .volunteering, .overseasKoreans,
    .foreignResidents, .electricityIndustry, .telecommunications, .productSafety,
    .housing, .infrastructure, .intellectualProperty, .truthCommission,
    .railways, .youngAdults, .koreanWave, .maritimeSafety,
    .oceanPolicy, .museums, .disability, .olderPersons,
    .publicHealth, .youthProtection,
    .environmentalPolicy, .fireServices, .constructionIndustry, .sustainableDevelopment,
    .youth, .agriculture, .carbonNeutrality, .microEnterprises,
    .artificialIntelligence, .dataIndustry]

def Code.title : Code → String
  | .constitution => "대한민국헌법"
  | .civil => "민법"
  | .criminal => "형법"
  | .commercial => "상법"
  | .civilProcedure => "민사소송법"
  | .criminalProcedure => "형사소송법"
  | .administrative => "행정기본법"
  | .october27 => "10ㆍ27법난 피해자의 명예회복 등에 관한 법률"
  | .itaewon => "10ㆍ29이태원참사 피해자 권리보장과 진상규명 및 재발방지를 위한 특별법"
  | .report112 => "112신고의 운영 및 처리에 관한 법률"
  | .rescue119 => "119구조ㆍ구급에 관한 법률"
  | .emergency119 => "119긴급신고의 관리 및 운영에 관한 법률"
  | .flightDecember29 => "12ㆍ29여객기참사 피해구제 및 지원 등을 위한 특별법"
  | .veterans1959 => "1959년 12월 31일 이전에 퇴직한 군인의 퇴직급여금지급에 관한 특별법"
  | .dismissal1980 => "1980년해직공무원의보상등에관한특별조치법"
  | .soloEnterprise => "1인 창조기업 육성에 관한 법률"
  | .pyeongChang2018 => "2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법"
  | .administrativeProcedure => "행정절차법"
  | .administrativeAppeals => "행정심판법"
  | .administrativeLitigation => "행정소송법"
  | .administrativeInvestigation => "행정조사기본법"
  | .publicOrder => "질서위반행위규제법"
  | .civilExecution => "민사집행법"
  | .nonContentious => "비송사건절차법"
  | .courtOrganization => "법원조직법"
  | .nationalTaxes => "국세기본법"
  | .localTaxes => "지방세기본법"
  | .nationality => "국적법"
  | .constitutionalCourt => "헌법재판소법"
  | .nationalAssembly => "국회법"
  | .governmentOrganization => "정부조직법"
  | .localAutonomy => "지방자치법"
  | .nationalOfficials => "국가공무원법"
  | .localOfficials => "지방공무원법"
  | .petition => "청원법"
  | .informationDisclosure => "공공기관의 정보공개에 관한 법률"
  | .personalInformation => "개인정보 보호법"
  | .promulgation => "법령 등 공포에 관한 법률"
  | .genderEquality => "양성평등기본법"
  | .administrativeRegulation => "행정규제기본법"
  | .civilPetitions => "민원 처리에 관한 법률"
  | .electronicGovernment => "전자정부법"
  | .publicRecords => "공공기록물 관리에 관한 법률"
  | .publicData => "공공데이터의 제공 및 이용 활성화에 관한 법률"
  | .governmentEvaluation => "정부업무평가 기본법"
  | .statistics => "통계법"
  | .stateCompensation => "국가배상법"
  | .legalAid => "법률구조법"
  | .civilConciliation => "민사조정법"
  | .arbitration => "중재법"
  | .familyLitigation => "가사소송법"
  | .privateInternational => "국제사법"
  | .familyRegistration => "가족관계의 등록 등에 관한 법률"
  | .realEstateRegistration => "부동산등기법"
  | .commercialRegistration => "상업등기법"
  | .courtDeposit => "공탁법"
  | .residentRegistration => "주민등록법"
  | .nationalFinance => "국가재정법"
  | .localFinance => "지방재정법"
  | .nationalAccounting => "국가회계법"
  | .localAccounting => "지방회계법"
  | .nationalContracts => "국가를 당사자로 하는 계약에 관한 법률"
  | .localContracts => "지방자치단체를 당사자로 하는 계약에 관한 법률"
  | .laborStandards => "근로기준법"
  | .employmentPolicy => "고용정책 기본법"
  | .laborRelations => "노동조합 및 노동관계조정법"
  | .minimumWage => "최저임금법"
  | .socialSecurity => "사회보장기본법"
  | .socialWelfare => "사회복지사업법"
  | .healthcare => "보건의료기본법"
  | .healthInsurance => "국민건강보험법"
  | .education => "교육기본법"
  | .healthyFamily => "건강가정기본법"
  | .higherEducation => "고등교육법"
  | .lifelongEducation => "평생교육법"
  | .culture => "문화기본법"
  | .koreanLanguage => "국어기본법"
  | .consumers => "소비자기본법"
  | .smallEnterprises => "중소기업기본법"
  | .cooperatives => "협동조합 기본법"
  | .scienceTechnology => "과학기술기본법"
  | .intelligentInformatization => "지능정보화 기본법"
  | .electronicDocuments => "전자문서 및 전자거래 기본법"
  | .nationalTerritory => "국토기본법"
  | .waterManagement => "물관리기본법"
  | .internationalDevelopment => "국제개발협력기본법"
  | .architecture => "건축기본법"
  | .healthScreening => "건강검진기본법"
  | .supplyChains => "경제안보를 위한 공급망 안정화 지원 기본법"
  | .policeWelfare => "경찰공무원 보건안전 및 복지 기본법"
  | .tourism => "관광기본법"
  | .spatialData => "국가공간정보 기본법"
  | .veteransPolicy => "국가보훈 기본법"
  | .heritage => "국가유산기본법"
  | .standards => "국가표준기본법"
  | .safetyEducation => "국민 안전교육 진흥 기본법"
  | .leisure => "국민여가활성화기본법"
  | .militaryMeals => "군급식기본법"
  | .militaryWelfare => "군인복지기본법"
  | .militaryService => "군인의 지위 및 복무에 관한 기본법"
  | .workerWelfare => "근로복지기본법"
  | .remoteEducation => "디지털 기반의 원격교육 활성화 기본법"
  | .culturalIndustry => "문화산업진흥 기본법"
  | .civilDefense => "민방위기본법"
  | .communications => "방송통신발전 기본법"
  | .charges => "부담금관리 기본법"
  | .forestry => "산림기본법"
  | .lifeSafety => "생명안전기본법"
  | .firefighterWelfare => "소방공무원 보건안전 및 복지 기본법"
  | .fisheries => "수산업ㆍ어촌 발전 기본법"
  | .sports => "스포츠기본법"
  | .foodSafety => "식품안전기본법"
  | .violencePrevention => "여성폭력방지기본법"
  | .film => "영상진흥기본법"
  | .population => "인구전략기본법"
  | .humanResources => "인적자원개발 기본법"
  | .qualifications => "자격기본법"
  | .volunteering => "자원봉사활동 기본법"
  | .overseasKoreans => "재외동포기본법"
  | .foreignResidents => "재한외국인 처우 기본법"
  | .electricityIndustry => "전기산업발전기본법"
  | .telecommunications => "전기통신기본법"
  | .productSafety => "제품안전기본법"
  | .housing => "주거기본법"
  | .infrastructure => "지속가능한 기반시설 관리 기본법"
  | .intellectualProperty => "지식재산 기본법"
  | .truthCommission => "진실ㆍ화해를 위한 과거사정리 기본법"
  | .railways => "철도산업발전기본법"
  | .youngAdults => "청년기본법"
  | .koreanWave => "한류산업진흥 기본법"
  | .maritimeSafety => "해사안전기본법"
  | .oceanPolicy => "해양수산발전 기본법"
  | .museums => "박물관 및 미술관 진흥법"
  | .disability => "장애인복지법"
  | .olderPersons => "노인복지법"
  | .publicHealth => "국민건강증진법"
  | .youthProtection => "청소년 보호법"
  | .environmentalPolicy => "환경정책기본법"
  | .fireServices => "소방기본법"
  | .constructionIndustry => "건설산업기본법"
  | .sustainableDevelopment => "지속가능발전 기본법"
  | .youth => "청소년 기본법"
  | .agriculture => "농업ㆍ농촌 및 식품산업 기본법"
  | .carbonNeutrality => "기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법"
  | .microEnterprises => "소상공인기본법"
  | .artificialIntelligence => "인공지능 발전과 신뢰 기반 조성 등에 관한 기본법"
  | .dataIndustry => "데이터 산업진흥 및 이용촉진에 관한 기본법"

/-- 같은 본조 아래의 가지번호를 구분한다. 제275조의2는 ⟨275, 2⟩이다. -/
structure Number where
  main : Nat
  sub : Nat := 0
  deriving Repr, DecidableEq, BEq, Inhabited

def Number.label (n : Number) : String :=
  if n.sub == 0 then s!"제{n.main}조" else s!"제{n.main}조의{n.sub}"

def Number.lt (a b : Number) : Bool :=
  a.main < b.main || (a.main == b.main && a.sub < b.sub)

/-- 정족수 계산에 넣는 재적 수, 출석 수, 찬성 수. 상법에서는 산입 제외분을 먼저 뺀다. -/
structure Vote where
  total : Nat
  present : Nat
  yes : Nat
  deriving Repr

abbrev Vote.valid (v : Vote) : Prop :=
  0 < v.total ∧ v.yes ≤ v.present ∧ v.present ≤ v.total

/-- 과반수는 정확히 절반인 경우를 포함하지 않는다. -/
abbrev majority (votes base : Nat) : Prop := base < 2 * votes

/-- '3분의 2 이상'은 등호를 포함한다. 나눗셈의 내림을 피한다. -/
abbrev twoThirds (votes base : Nat) : Prop := 2 * base ≤ 3 * votes

/-- 일 단위 기간의 초일 산입과 말일 연장. 달력 및 공휴일 데이터는 호출자가 제공한다. -/
structure DayRule where
  includeFirst : Bool
  extendClosed : Bool
  deriving DecidableEq, Repr

/-- 시작일을 0으로 센 만료일. 양의 기간에 대해 원래 말일부터 연속된 휴일 수를 입력한다. -/
def DayRule.lastOffset (rule : DayRule) (days consecutiveClosed : Nat) : Nat :=
  (if rule.includeFirst then days - 1 else days) +
    (if rule.extendClosed then consecutiveClosed else 0)

/-- 행위 후에 생긴 법령 변경의 효과를 이전 법과 비교한 결과. -/
inductive Change where
  | unchanged | heavier | lighter | abolished
  deriving Repr, DecidableEq

inductive ApplicableLaw where
  | atAct | later | special
  deriving Repr, DecidableEq

end KoreanLaw
