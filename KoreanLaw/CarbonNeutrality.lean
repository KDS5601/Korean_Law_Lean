import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법 -/

namespace KoreanLaw.CarbonNeutrality

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기후변화» : LegalTerm .carbonNeutrality :=
  ⟨"기후변화", "제2조제1호", "“기후변화”란 사람의 활동으로 인하여 온실가스의 농도가 변함으로써 상당 기간 관찰되어 온 자연적인 기후변동에 추가적으로 일어나는 기후체계의 변화를 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«이상기후» : LegalTerm .carbonNeutrality :=
  ⟨"이상기후", "제2조제1호의2", "“이상기후”란 「기후ㆍ기후변화 감시 및 예측 등에 관한 법률」 제2조제9호에 따른 이상기후를 말한다."⟩

/-- 제2조제1호의3. 정의 선언. -/
def «정의».«극한기후» : LegalTerm .carbonNeutrality :=
  ⟨"극한기후", "제2조제1호의3", "“극한기후”란 「기후ㆍ기후변화 감시 및 예측 등에 관한 법률」 제7조제1항제3호에 따른 극한기후를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기후위기» : LegalTerm .carbonNeutrality :=
  ⟨"기후위기", "제2조제2호", "“기후위기”란 기후변화가 극단적인 날씨뿐만 아니라 물 부족, 식량 부족, 해양산성화, 해수면 상승, 생태계 붕괴 등 인류 문명에 회복할 수 없는 위험을 초래하여 획기적인 온실가스 감축이 필요한 상태를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«탄소중립» : LegalTerm .carbonNeutrality :=
  ⟨"탄소중립", "제2조제3호", "“탄소중립”이란 대기 중에 배출ㆍ방출 또는 누출되는 온실가스의 양에서 온실가스 흡수의 양을 상쇄한 순배출량(이하 “순배출량”이라 한다)이 영(零)이 되는 상태를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«탄소중립 사회» : LegalTerm .carbonNeutrality :=
  ⟨"탄소중립 사회", "제2조제4호", "“탄소중립 사회”란 화석연료에 대한 의존도를 낮추거나 없애고 기후위기 적응 및 정의로운 전환을 위한 재정ㆍ기술ㆍ제도 등의 기반을 구축함으로써 탄소중립을 원활히 달성하고 그 과정에서 발생하는 피해와 부작용을 예방 및 최소화할 수 있도록 하는 사회를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«온실가스» : LegalTerm .carbonNeutrality :=
  ⟨"온실가스", "제2조제5호", "“온실가스”란 적외선 복사열을 흡수하거나 재방출하여 온실효과를 유발하는 대기 중의 가스 상태의 물질로서 이산화탄소(CO2), 메탄(CH4), 아산화질소(N2O), 수소불화탄소(HFCs), 과불화탄소(PFCs), 육불화황(SF6) , 삼불화질소(NF3) 및 그 밖에 대통령령으로 정하는 물질을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«온실가스 배출» : LegalTerm .carbonNeutrality :=
  ⟨"온실가스 배출", "제2조제6호", "“온실가스 배출”이란 사람의 활동에 수반하여 발생하는 온실가스를 대기 중에 배출ㆍ방출 또는 누출시키는 직접배출과 다른 사람으로부터 공급된 전기 또는 열(연료 또는 전기를 열원으로 하는 것만 해당한다)을 사용함으로써 온실가스가 배출되도록 하는 간접배출을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«온실가스 감축» : LegalTerm .carbonNeutrality :=
  ⟨"온실가스 감축", "제2조제7호", "“온실가스 감축”이란 기후변화를 완화 또는 지연시키기 위하여 온실가스 배출량을 줄이거나 흡수하는 모든 활동을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«온실가스 흡수» : LegalTerm .carbonNeutrality :=
  ⟨"온실가스 흡수", "제2조제8호", "“온실가스 흡수”란 토지이용, 토지이용의 변화 및 임업활동 등에 의하여 대기로부터 온실가스가 제거되는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«신ㆍ재생에너지» : LegalTerm .carbonNeutrality :=
  ⟨"신ㆍ재생에너지", "제2조제9호", "“신ㆍ재생에너지”란 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호에 따른 재생에너지와 「수소경제 육성 및 수소 안전관리에 관한 법률」 제2조제6호 및 제11호에 따른 연료전지등에 활용되는 에너지 및 수소에너지를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«에너지 전환» : LegalTerm .carbonNeutrality :=
  ⟨"에너지 전환", "제2조제10호", "“에너지 전환”이란 에너지의 생산, 전달, 소비에 이르는 시스템 전반을 기후위기 대응(온실가스 감축, 기후위기 적응 및 관련 기반의 구축 등 기후위기에 대응하기 위한 일련의 활동을 말한다. 이하 같다)과 환경성ㆍ안전성ㆍ에너지안보ㆍ지속가능성을 추구하도록 전환하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«기후위기 적응» : LegalTerm .carbonNeutrality :=
  ⟨"기후위기 적응", "제2조제11호", "“기후위기 적응”이란 기후위기에 대한 취약성을 줄이고 기후위기로 인한 건강피해와 자연재해에 대한 적응역량과 회복력을 높이는 등 현재 나타나고 있거나 미래에 나타날 것으로 예상되는 기후위기의 파급효과와 영향을 최소화하거나 유익한 기회로 촉진하는 모든 활동을 말한다."⟩

/-- 제2조제11호의2. 정의 선언. -/
def «정의».«기후위기 적응정보» : LegalTerm .carbonNeutrality :=
  ⟨"기후위기 적응정보", "제2조제11호의2", "“기후위기 적응정보”란 기후변화가 생태계, 생물다양성, 대기, 물환경, 보건, 농림ㆍ식품, 산림, 해양ㆍ수산, 산업, 방재 등에 미치는 영향, 취약성, 위험 및 사회적ㆍ경제적 파급효과를 조사ㆍ평가한 자료와 기후위기 적응 정책을 마련ㆍ추진하는 과정에서 수집ㆍ활용되는 모든 자료 및 분석 결과물 등을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«기후정의» : LegalTerm .carbonNeutrality :=
  ⟨"기후정의", "제2조제12호", "“기후정의”란 기후변화를 야기하는 온실가스 배출에 대한 사회계층별 책임이 다름을 인정하고 기후위기를 극복하는 과정에서 모든 이해관계자들이 의사결정과정에 동등하고 실질적으로 참여하며 기후변화의 책임에 따라 탄소중립 사회로의 이행 부담과 녹색성장의 이익을 공정하게 나누어 사회적ㆍ경제적 및 세대 간의 평등을 보장하는 것을 말한다."⟩

/-- 제2조제12호의2. 정의 선언. -/
def «정의».«기후위기 취약계층» : LegalTerm .carbonNeutrality :=
  ⟨"기후위기 취약계층", "제2조제12호의2", "“기후위기 취약계층”이란 노인, 아동, 저소득층, 야외노동자, 농업ㆍ어업 종사자, 취약 시설ㆍ지역 거주자 등 생물학적 및 사회적ㆍ경제적ㆍ지리적 여건으로 인하여 기후위기에 대한 취약성이 상대적으로 높고 기후 회복력이 낮은 집단을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«정의로운 전환» : LegalTerm .carbonNeutrality :=
  ⟨"정의로운 전환", "제2조제13호", "“정의로운 전환”이란 탄소중립 사회로 이행하는 과정에서 직ㆍ간접적 피해를 입을 수 있는 지역이나 산업의 노동자, 농민, 중소상공인 등을 보호하여 이행 과정에서 발생하는 부담을 사회적으로 분담하고 취약계층의 피해를 최소화하는 정책방향을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«녹색성장» : LegalTerm .carbonNeutrality :=
  ⟨"녹색성장", "제2조제14호", "“녹색성장”이란 에너지와 자원을 절약하고 효율적으로 사용하여 기후변화와 환경훼손을 줄이고 청정에너지와 녹색기술의 연구개발을 통하여 새로운 성장동력을 확보하며 새로운 일자리를 창출해 나가는 등 경제와 환경이 조화를 이루는 성장을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«녹색경제» : LegalTerm .carbonNeutrality :=
  ⟨"녹색경제", "제2조제15호", "“녹색경제”란 화석에너지의 사용을 단계적으로 축소하고 녹색기술과 녹색산업을 육성함으로써 국가경쟁력을 강화하고 지속가능발전을 추구하는 경제를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«녹색기술» : LegalTerm .carbonNeutrality :=
  ⟨"녹색기술", "제2조제16호", "“녹색기술”이란 기후변화대응 기술(「기후변화대응 기술개발 촉진법」 제2조제6호에 따른 기후변화대응 기술을 말한다), 에너지 이용 효율화 기술, 청정생산기술, 신ㆍ재생에너지 기술, 자원순환(「순환경제사회 전환 촉진법」 제2조제6호에 따른 자원순환을 말한다. 이하 같다) 및 친환경 기술(관련 융합기술을 포함한다) 등 사회ㆍ경제 활동의 전 과정에 걸쳐 화석에너지의 사용을 대체하고 에너지와 자원을 효율적으로 사용하여 탄소중립을 이루고 녹색성장을 촉진하기 위한 기술을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«녹색산업» : LegalTerm .carbonNeutrality :=
  ⟨"녹색산업", "제2조제17호", "“녹색산업”이란 온실가스를 배출하는 화석에너지의 사용을 대체하고 에너지와 자원 사용의 효율을 높이며, 환경을 개선할 수 있는 재화의 생산과 서비스의 제공 등을 통하여 탄소중립을 이루고 녹색성장을 촉진하기 위한 모든 산업을 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«국가기후위기대응위원회» : Institution .carbonNeutrality :=
  ⟨"국가기후위기대응위원회", "제15조제1항", .required, "정부의 탄소중립 사회로의 이행과 녹색성장의 추진을 위한 주요 정책 및 계획과 그 시행에 관한 사항을 심의ㆍ의결하기 위하여 대통령 소속으로 국가기후위기대응위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«특별위원회» : Institution .carbonNeutrality :=
  ⟨"특별위원회", "제19조제1항", .optional, "위원회는 그 소관 업무를 효율적으로 수행하기 위하여 대통령령으로 정하는 바에 따라 위원회에 분과위원회 또는 특별위원회를 둘 수 있다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .carbonNeutrality :=
  ⟨"분과위원회", "제19조제1항", .optional, "위원회는 그 소관 업무를 효율적으로 수행하기 위하여 대통령령으로 정하는 바에 따라 위원회에 분과위원회 또는 특별위원회를 둘 수 있다."⟩

/-- 제19조제4항. 설치 선언. -/
def «설치».«전문위원회» : Institution .carbonNeutrality :=
  ⟨"전문위원회", "제19조제4항", .optional, "분과위원회는 분과별로 심의ㆍ의결할 안건을 미리 검토하고, 위원회에서 위임받은 사항을 처리하기 위하여 전문위원회를 둘 수 있다."⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«지방기후위기대응위원회» : Institution .carbonNeutrality :=
  ⟨"지방기후위기대응위원회", "제22조제1항", .optional, "지방자치단체의 탄소중립 사회로의 이행과 녹색성장의 추진을 위한 주요 정책 및 계획과 그 시행에 관한 사항을 심의ㆍ의결하기 위하여 지방자치단체별로 지방기후위기대응위원회(이하 “지방위원회”라 한다)를 둘 수 있다."⟩

/-- 제72조제4항. 설치 선언. -/
def «설치».«기금운용심의회» : Institution .carbonNeutrality :=
  ⟨"기금운용심의회", "제72조제4항", .required, "기금의 운용ㆍ관리에 관한 종합적인 사항을 심의하기 위하여 「국가재정법」 제74조에 따라 기후에너지환경부장관 소속으로 기금운용심의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 국가비전의 탄소중립 목표 연도. -/
def targetYear : Nat := 2050

/-- 제7조제5항. 국가전략을 재검토하고 필요한 경우 변경한다. -/
abbrev strategyReview (intervalYears : Nat) (reviewed necessary changed : Prop) : Prop :=
  intervalYears = 5 ∧ reviewed ∧ (necessary → changed)

/-- 제8조제4항. 중장기감축목표등을 변경하거나 새로 설정한 경우의 국회 보고 의무. -/
abbrev targetReport (changed newlySet promptlyReported : Prop) : Prop :=
  changed ∨ newlySet → promptlyReported

/-- 제9조제3항. 연도별 목표 미달 시 결과 보고서 공개일부터 60일 이내 보완 계획 제출. -/
abbrev shortfallPlan (missedTarget : Prop) (daysAfterPublication : Nat)
    (submitted additionalReductions : Prop) : Prop :=
  missedTarget → daysAfterPublication ≤ 60 ∧ submitted ∧ additionalReductions

/-- 제9조제6항. 정당한 사유 없이 계획 작성ㆍ제출 또는 보완을 이행하지 않은 경우의 공표. -/
abbrev disclosure (planFailure supplementFailure goodCause published : Prop) : Prop :=
  (planFailure ∨ supplementFailure) ∧ ¬ goodCause → published

/-- 제10조제1항. 국가기본계획의 계획기간과 수립ㆍ시행 주기. -/
abbrev nationalPlan (horizonYears intervalYears : Nat) : Prop :=
  horizonYears = 20 ∧ intervalYears = 5

/-- 제11조제1항. 시ㆍ도계획의 계획기간과 수립ㆍ시행 주기. -/
abbrev provincialPlan (horizonYears intervalYears : Nat) : Prop :=
  horizonYears = 10 ∧ intervalYears = 5

/-- 제12조제1항. 시ㆍ군ㆍ구계획의 기간과 국가ㆍ시도 계획 및 지역 특성의 고려. -/
abbrev municipalPlan (horizonYears intervalYears : Nat) (national provincial localFactors : Prop) : Prop :=
  horizonYears = 10 ∧ intervalYears = 5 ∧ national ∧ provincial ∧ localFactors

/-- 제13조제1항. 국가기본계획의 연례 점검과 결과 보고서 공개. -/
abbrev annualReview (qualitative quantitative reportPublished : Prop) : Prop :=
  qualitative ∧ quantitative ∧ reportPublished

/-- 제15조제2항. 국가기후위기대응위원회는 위원장 2명을 포함하여 30명 이상 60명 이내이다. -/
abbrev committee (chairs members : Nat) : Prop :=
  chairs = 2 ∧ 30 ≤ members ∧ members ≤ 60

/-- 제15조제8항. 제4항제2호 위원의 임기와 연임 횟수. -/
abbrev appointedTerm (years renewals : Nat) : Prop := years = 2 ∧ renewals ≤ 1

/-- 제17조제2항 본문. 서면 심의ㆍ의결을 제외한 회의의 개의 및 의결 정족수. -/
abbrev passesAtMeeting (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제19조의2제2항ㆍ제3항. 기후시민회의 구성에서 고려할 요소 및 토론 결과 보고. -/
abbrev citizensAssembly (region sex age reported : Prop) : Prop :=
  region ∧ sex ∧ age ∧ reported

/-- 제26조제2항. 공공기관등의 목표 준수와 연간 이행실적 제출ㆍ공개. -/
abbrev publicEntity (complied submitted published : Prop) : Prop :=
  complied ∧ submitted ∧ published

/-- 제27조제5항. 관리업체의 비공개 요청 접수 후 심사ㆍ결정과 30일 이내 결과 통지. -/
abbrev nondisclosure (requested committeeFormed decided notified : Prop)
    (daysAfterRequest : Nat) : Prop :=
  requested → committeeFormed ∧ decided ∧ notified ∧ daysAfterRequest ≤ 30

/-- 제27조제6항. 목표 미달 시의 개선명령 기간 상한과 관리업체의 개선계획 작성ㆍ이행. -/
abbrev improvement (ordered : Prop) (months : Nat) (planned implemented : Prop) : Prop :=
  ordered → months ≤ 12 ∧ planned ∧ implemented

/-- 제28조제1항. 관리업체의 사업장ㆍ시설 이전과 승계 후 지정요건 충족. -/
abbrev succession (merger split sale lease transferred wouldQualify : Prop) : Prop :=
  (merger ∨ split ∨ sale ∨ lease) ∧ transferred ∧ wouldQualify

/-- 제28조제2항. 권리ㆍ의무 이전 시 계약서 작성일부터 15일 이내 보고할 주체. -/
abbrev transferReport (days : Nat) (transferorExists transferorReported successorReported : Prop) : Prop :=
  days ≤ 15 ∧ (transferorExists → transferorReported) ∧ (¬ transferorExists → successorReported)

/-- 제35조제4항. 등록된 국제감축실적의 거래ㆍ소멸 신고와 국경 간 이전의 사전 승인. -/
abbrev internationalCredit (traded extinguished outgoing incoming reported priorApproval : Prop) : Prop :=
  (traded ∨ extinguished → reported) ∧ (outgoing ∨ incoming → priorApproval)

/-- 제36조제5항. 정부의 배출량 등 정보ㆍ통계 분석, 검증 및 매년 공개. -/
abbrev emissionsData (analyzed verified publishedAnnually : Prop) : Prop :=
  analyzed ∧ verified ∧ publishedAnnually

/-- 제37조의2. 두 종류의 시나리오를 활용한 분야별 영향 예측과 정책 기초자료 활용. -/
abbrev prediction (nationalScenario climateScenario forecast usedForPolicy : Prop) : Prop :=
  nationalScenario ∧ climateScenario ∧ forecast ∧ usedForPolicy

/-- 제38조제1항ㆍ제3항. 국가 기후위기적응대책의 수립 주기와 수립ㆍ변경 시 심의. -/
abbrev adaptation (intervalYears : Nat) (minorAmendment reviewed : Prop) : Prop :=
  intervalYears = 5 ∧ (¬ minorAmendment → reviewed)

/-- 제39조제1항. 적응대책과 세부시행계획의 연례 점검 및 위원회 심의 후 공개. -/
abbrev progress (measuresChecked planChecked publishedAfterReview : Prop) : Prop :=
  measuresChecked ∧ planChecked ∧ publishedAfterReview

/-- 제40조제4항. 지방 적응대책 점검 결과의 제출처. 시ㆍ군ㆍ구는 관할 시ㆍ도지사에게도 제출한다. -/
abbrev localReport (municipal sentToMinister sentToGovernor : Prop) : Prop :=
  sentToMinister ∧ (municipal → sentToGovernor)

/-- 제41조제1항. 취약기관의 적응대책 수립ㆍ시행 및 이행실적 작성 주기. -/
abbrev vulnerableEntity (planYears performanceYears : Nat) : Prop :=
  planYears = 5 ∧ performanceYears = 1

/-- 제71조. 매 회계연도 교통ㆍ에너지ㆍ환경세의 1천분의 70을 전입한다. 반올림 전 금액. -/
def fundTransfer (tax : Nat) : Rat := (tax : Rat) * 70 / 1000

/-- 제72조의2. 기금 사업 성과 평가와 국회 보고. -/
abbrev fundReview (evaluated reportedToAssembly : Prop) : Prop :=
  evaluated ∧ reportedToAssembly

/-- 제78조제1항ㆍ제2항. 계획 수립ㆍ변경의 지체 없는 의회 보고와 경미한 변경의 예외. -/
abbrev legislativeReport (adopted changed minor promptlyReported : Prop) : Prop :=
  adopted ∨ (changed ∧ ¬ minor) → promptlyReported

/-- 제83조제1항. 산정자료ㆍ명세서 관련 위반 또는 개선명령 불이행 시 과태료 상한(원). -/
abbrev fine (dataViolation statementViolation failedOrder : Prop) (won : Nat) : Prop :=
  dataViolation ∨ statementViolation ∨ failedOrder → won ≤ 10000000

end KoreanLaw.CarbonNeutrality
