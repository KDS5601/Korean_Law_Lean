import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가통합교통체계효율화법 -/

namespace KoreanLaw.IntegratedTransport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«교통» : LegalTerm .integratedTransport :=
  ⟨"교통", "제2조제1호", "“교통”이란 사람 또는 화물을 한 장소에서 다른 장소로 이동하기 위한 행위, 활동, 기능 또는 과정 등을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«물류» : LegalTerm .integratedTransport :=
  ⟨"물류", "제2조제2호", "“물류”란 「물류정책기본법」 제2조제1항제1호에 따른 물류를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«교통수단» : LegalTerm .integratedTransport :=
  ⟨"교통수단", "제2조제3호", "“교통수단”이란 사람 또는 화물을 운송하는 데에 이용되는 자전거ㆍ자동차ㆍ열차ㆍ항공기 및 선박 등을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«교통시설» : LegalTerm .integratedTransport :=
  ⟨"교통시설", "제2조제4호", "“교통시설”이란 교통수단의 운행에 필요한 도로ㆍ철도ㆍ공항ㆍ항만ㆍ터미널 등의 시설과 그 시설에 부속되어 교통수단의 원활한 운행을 보조하는 시설 또는 공작물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공공교통시설» : LegalTerm .integratedTransport :=
  ⟨"공공교통시설", "제2조제5호", "“공공교통시설”이란 제18호의 공공기관 또는 「사회기반시설에 대한 민간투자법」 제2조제7호에 따른 사업시행자가 개발ㆍ운영 또는 관리하는 교통시설을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«교통체계» : LegalTerm .integratedTransport :=
  ⟨"교통체계", "제2조제6호", "“교통체계”란 사람 또는 화물의 운송과 관련된 활동을 효과적으로 수행하기 위하여 서로 유기적으로 연계된 교통수단, 교통시설 및 교통운영과 이와 관련된 산업 및 제도를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«국가기간교통시설» : LegalTerm .integratedTransport :=
  ⟨"국가기간교통시설", "제2조제7호", "“국가기간교통시설”이란 지역 간 간선교통 기능을 수행하는 다음 각 목의 어느 하나에 해당하는 교통시설을 말한다.\n가. 「도로법」 제10조제1호 및 제2호에 따른 고속국도 및 일반국도\n나. 「철도의 건설 및 철도시설 유지관리에 관한 법률」 제2조제2호부터 제4호까지의 규정에 따른 고속철도, 광역철도 및 일반철도\n다. 「공항시설법」 제2조제3호에 따른 공항\n라. 「항만법」 제2조제2호에 따른 무역항\n마. 그 밖에 대통령령으로 정하는 교통시설"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«국가기간교통망» : LegalTerm .integratedTransport :=
  ⟨"국가기간교통망", "제2조제8호", "“국가기간교통망”이란 국가기간교통시설(國家基幹交通施設)이 서로 유기적인 기능을 발휘할 수 있도록 하고 이를 이용하는 교통수단이 신속ㆍ안전ㆍ편리하게 운행할 수 있도록 하기 위하여 체계적으로 구성한 교통망을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«교통조사» : LegalTerm .integratedTransport :=
  ⟨"교통조사", "제2조제9호", "“교통조사”란 교통과 관련된 계획을 합리적으로 수립ㆍ집행하고 아울러 교통수단과 교통시설을 효율적으로 운용하기 위하여 현장 방문 조사, 연구보고서 등 문헌 조사 또는 제14조에 따른 정보통신수단 등을 통한 조사 등의 방법으로 교통수단 및 교통시설의 운영 실태와 통행량 등에 관하여 조사하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«교통물류거점» : LegalTerm .integratedTransport :=
  ⟨"교통물류거점", "제2조제10호", "“교통물류거점”이란 하나 또는 둘 이상의 교통수단을 이용하여 대규모 여객 또는 화물의 연계운송ㆍ환승ㆍ환적(換積)ㆍ하역ㆍ보관 등 주요 교통물류활동이 이루어지고 있는 공항ㆍ항만ㆍ철도역ㆍ터미널ㆍ산업단지 등 주요 근거지로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 제1종 교통물류거점: 국제교류 및 교역 관련 교통물류활동이나 국내 주요 권역 간 교통물류활동이 대규모로 이루어지는 거점으로서 국가기간교통망과의 연계교통체계 구축 등을 국가적 차원에서 관리ㆍ지원하기 위하여 제37조제1항제1호에 따라 지정ㆍ고시 된 교통물류거점\n나. 제2종 교통물류거점: 주로 지역 간 또는 권역 내 교통물류활동이 중소규모로 이루어지는 거점으로서 국가기간교통망 또는 지선교통망과의 연계교통체계 구축 등을 국가적 또는 지역적 차원에서 관리ㆍ지원하기 위하여 제37조제1항제2호에 따라 지정ㆍ고시 된 교통물류거점\n다. 제3종 교통물류거점: 가목 및 나목을 제외한 것으로서 연계교통체계 구축 등을 지역적 차원에서 관리ㆍ지원하기 위하여 제37조제1항제3호에 따라 지정ㆍ고시 된 교통물류거점"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«연계교통시설» : LegalTerm .integratedTransport :=
  ⟨"연계교통시설", "제2조제11호", "“연계교통시설”이란 주요 교통물류거점 간 또는 교통물류거점과 주변 국가기간교통망 등 간의 원활한 연계를 위한 도로, 철도 등 교통시설을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«환승시설» : LegalTerm .integratedTransport :=
  ⟨"환승시설", "제2조제12호", "“환승시설”이란 육상ㆍ해상 또는 항공 교통수단의 여객 등의 이용자가 다른 노선이나 다른 교통수단을 편리하게 이용하도록 하기 위하여 주차장, 공항여객터미널, 항만대기실, 철도역, 도시철도역, 버스정류소 또는 여객자동차터미널 등의 기능을 제공하는 시설을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«환승센터» : LegalTerm .integratedTransport :=
  ⟨"환승센터", "제2조제13호", "“환승센터”란 교통수단 간의 연계교통 및 환승활동을 원활하게 할 목적으로 일정 환승시설이 상호 연계성을 갖고 한 장소에 집합되어 있는 시설로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 주차장형 환승센터: 대중교통 이용자의 주차 및 환승활동 지원을 주된 기능으로 하는 환승센터\n나. 대중교통 연계수송형 환승센터: 대중교통수단 간의 연계수송 및 환승활동 지원을 주된 기능으로 하는 환승센터\n다. 터미널형 환승센터: 터미널 및 환승활동 지원을 주된 기능으로 하는 환승센터"⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«환승지원시설» : LegalTerm .integratedTransport :=
  ⟨"환승지원시설", "제2조제14호", "“환승지원시설”이란 복합환승센터에 설치하는 환승시설 외의 시설로서 일상생활과 사회경제활동에 필요한 편의시설ㆍ상업시설ㆍ문화시설ㆍ업무시설ㆍ숙박시설ㆍ주거시설 등 지원기능을 수행하는 시설을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«복합환승센터» : LegalTerm .integratedTransport :=
  ⟨"복합환승센터", "제2조제15호", "“복합환승센터”란 열차ㆍ항공기ㆍ선박ㆍ지하철ㆍ버스ㆍ택시ㆍ승용차 등 교통수단 간의 원활한 연계교통 및 환승활동과 상업ㆍ업무 등 사회경제적 활동을 복합적으로 지원하기 위하여 환승시설 및 환승지원시설이 상호 연계성을 가지고 한 장소에 모여 있는 시설로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 국가기간복합환승센터: 국가기간교통망 구축을 위한 권역 간 대용량 환승교통의 효율적인 처리와 상업ㆍ문화ㆍ주거ㆍ숙박 등 지원기능을 복합적으로 수행하기 위하여 제45조에 따라 지정된 복합환승센터\n나. 광역복합환승센터: 주로 권역 내의 환승교통 처리와 상업ㆍ문화ㆍ주거ㆍ숙박 등 지원기능을 복합적으로 수행하기 위하여 제45조에 따라 지정된 복합환승센터\n다. 일반복합환승센터: 가목 및 나목을 제외한 것으로서 지역 내의 환승교통 처리를 주된 기능으로 수행하기 위하여 제45조에 따라 지정된 복합환승센터"⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«지능형교통체계» : LegalTerm .integratedTransport :=
  ⟨"지능형교통체계", "제2조제16호", "“지능형교통체계”란 교통수단 및 교통시설에 대하여 전자ㆍ제어 및 통신 등 첨단교통기술과 교통정보를 개발ㆍ활용함으로써 교통체계의 운영 및 관리를 과학화ㆍ자동화하고, 교통의 효율성과 안전성을 향상시키는 교통체계를 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«교통기술» : LegalTerm .integratedTransport :=
  ⟨"교통기술", "제2조제17호", "“교통기술”이란 교통수단 및 교통시설의 개발ㆍ운영 및 관리에 관한 기술을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .integratedTransport :=
  ⟨"공공기관", "제2조제18호", "“공공기관”이란 중앙행정기관, 지방자치단체 또는 다음 각 목의 어느 하나에 해당하는 법인을 말한다.\n가. 「공공기관의 운영에 관한 법률」 제5조에 따른 공기업\n나. 「지방공기업법」 또는 대통령령으로 정하는 법률에 따라 설립된 공사 또는 공단 중 교통시설의 개발ㆍ운영 또는 관리를 담당하는 공사 또는 공단\n다. 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 또는 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 정부출연연구기관"⟩

/-- 제30조제1항. 설치 선언. -/
def «설치».«교통투자평가협회» : Institution .integratedTransport :=
  ⟨"교통투자평가협회", "제30조제1항", .optional, "평가대행자 및 교통투자평가 관련 업무에 종사하는 자는 교통투자평가 관련 업무의 건전한 발전을 도모하기 위하여 국토교통부장관의 인가를 받아 교통투자평가협회(이하 이 장에서 “협회”라 한다)를 설립할 수 있다."⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«특별교통대책본부» : Institution .integratedTransport :=
  ⟨"특별교통대책본부", "제34조제1항", .optional, "국토교통부장관은 특별교통대책의 수립 사유가 발생한 때에는 대통령령으로 정하는 바에 따라 국토교통부에 특별교통대책본부를 구성ㆍ운영할 수 있다."⟩

/-- 제91조제1항. 설치 선언. -/
def «설치».«한국 지능형교통체계협회» : Institution .integratedTransport :=
  ⟨"한국 지능형교통체계협회", "제91조제1항", .optional, "교통체계지능화사업을 경영하는 자 또는 이와 관련된 업무에 종사하는 자는 육상ㆍ해상ㆍ항공 교통 분야 지능형교통체계를 효율적으로 구축ㆍ운영하고 지능형교통체계의 발전기반을 조성하기 위하여 국토교통부장관의 인가를 받아 한국 지능형교통체계협회(이하 이 장에서 “협회”라 한다)를 설립할 수 있다."⟩

/-- 제106조제1항. 설치 선언. -/
def «설치».«국가교통위원회» : Institution .integratedTransport :=
  ⟨"국가교통위원회", "제106조제1항", .required, "국가교통체계에 관한 중요 정책 등과 다른 법령에서 정한 교통 관련 정책을 심의하기 위하여 국토교통부장관 소속으로 국가교통위원회를 둔다."⟩

/-- 제108조제1항. 설치 선언. -/
def «설치».«국가교통실무위원회» : Institution .integratedTransport :=
  ⟨"국가교통실무위원회", "제108조제1항", .required, "국가교통위원회에 관계 행정기관의 공무원과 교통 관련 분야에 관한 전문지식과 경험이 풍부한 자를 구성원으로 하는 분야별 국가교통실무위원회(이하 “실무위원회”라 한다)를 둔다."⟩

/-- 제110조제1항. 설치 선언. -/
def «설치».«지방교통위원회» : Institution .integratedTransport :=
  ⟨"지방교통위원회", "제110조제1항", .required, "지방자체단체 소관 주요 교통정책 등을 심의하기 위하여 시ㆍ도지사 소속으로 지방교통위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조제3항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 국가기간교통망계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 국가기간교통망계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제6항. 다른 계획과의 관계 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 중기 교통시설투자계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조제1항. 중기투자계획의 집행 실적 평가 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제1항. 교통수단 운행의 일시정지 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제3항. 개별교통조사의 협의 등 중 ‘30일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조의2제2항. 교통빅데이터플랫폼의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제1항. 타당성 평가 중 ‘매년’의 주기. -/
abbrev annual18p1 (years : Nat) : Prop :=
  years = 1

/-- 제22조. 평가대행자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항. 평가대행자의 등록취소 및 업무정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항제2호. 평가대행자의 등록취소 및 업무정지 등 중 ‘6개월 이내’. -/
abbrev bound25p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제1항제3호. 평가대행자의 등록취소 및 업무정지 등 중 ‘2년 이내’. -/
abbrev bound25p1i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제2항. 평가대행자의 등록취소 및 업무정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제25조제2항. 평가대행자의 등록취소 및 업무정지 등 중 ‘6개월 이내’. -/
abbrev bound25p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제2항제7호. 평가대행자의 등록취소 및 업무정지 등 중 ‘2년 이내’. -/
abbrev bound25p2i7 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제2항제7호. 평가대행자의 등록취소 및 업무정지 등 중 ‘3년 이상’. -/
abbrev bound25p2i7n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제29조제1항. 타당성 평가대행 실적의 보고 등 중 ‘매년’의 주기. -/
abbrev annual29p1 (years : Nat) : Prop :=
  years = 1

/-- 제29조제2항. 타당성 평가대행 실적의 보고 등 중 ‘매년’의 주기. -/
abbrev annual29p2 (years : Nat) : Prop :=
  years = 1

/-- 제33조제1항. 특별교통대책의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 특별교통대책의 수립 중 각 호의 결합(모두). -/
abbrev allItems33p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제36조제2항. 중기 연계교통체계 구축계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems36p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제44조제2항. 환승센터 및 복합환승센터 구축 기본계획 중 각 호의 결합(모두). -/
abbrev allItems44p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제45조제7항. 복합환승센터의 지정 중 각 호의 결합(모두). -/
abbrev allItems45p7 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제47조제4항. 복합환승센터의 지정 고시 등 중 ‘14일 이상’. -/
abbrev bound47p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제48조제3항. 복합환승센터 지정의 해제 등 중 ‘14일 이상’. -/
abbrev bound48p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제51조제2항. 복합환승센터개발실시계획 승인의 고시 중 ‘14일 이상’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제54조제1항. 토지 등의 수용ㆍ사용 중 ‘3분의 2 이상’. -/
abbrev ratio54p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제58조제3항. 국공유지의 처분 제한 중 ‘30일 이내’. -/
abbrev bound58p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제62조제1항. 지정ㆍ승인ㆍ인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제73조제2항. 지능형교통체계기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems73p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제73조제3항. 지능형교통체계기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle73p3 (years : Nat) : Prop :=
  years = 5

/-- 제74조제6항. 지방자치단체의 지능형교통체계계획 수립 등 중 ‘14일 이상’. -/
abbrev bound74p6 (days : Nat) : Prop :=
  days ≥ 14

/-- 제76조제1항. 지능형교통체계시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual76p1 (years : Nat) : Prop :=
  years = 1

/-- 제84조. 지능형교통체계 표준인증 및 품질인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제1항. 지능형교통체계 표준인증기관 및 품질인증기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제85조제1항. 지능형교통체계 표준인증기관 및 품질인증기관의 지정취소 중 ‘6개월 이내’. -/
abbrev bound85p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제85조제1항제3호. 지능형교통체계 표준인증기관 및 품질인증기관의 지정취소 중 ‘1년 이상’. -/
abbrev bound85p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제98조제4항. 교통기술 연구ㆍ개발사업의 추진 중 ‘매년’의 주기. -/
abbrev annual98p4 (years : Nat) : Prop :=
  years = 1

/-- 제99조제1항. 교통기술 연구ㆍ개발사업에 대한 참여 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제99조제1항. 교통기술 연구ㆍ개발사업에 대한 참여 제한 중 ‘5년 이내’. -/
abbrev bound99p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제103조. 교통신기술 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem103 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제107조제1항. 국가교통위원회의 구성 등 중 ‘30명 이내’. -/
abbrev bound107p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제115조. 벌칙 중 ‘3년 이하’. -/
abbrev bound115 (years : Nat) : Prop :=
  years ≤ 3

/-- 제115조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount115 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제116조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem116 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제116조. 벌칙 중 ‘2년 이하’. -/
abbrev bound116 (years : Nat) : Prop :=
  years ≤ 2

/-- 제116조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount116 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제117조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem117 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제117조. 벌칙 중 ‘2년 이하’. -/
abbrev bound117 (years : Nat) : Prop :=
  years ≤ 2

/-- 제117조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount117 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제118조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem118 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제118조. 벌칙 중 ‘1년 이하’. -/
abbrev bound118 (years : Nat) : Prop :=
  years ≤ 1

/-- 제118조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount118 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제119조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem119 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제119조. 벌칙 중 ‘1년 이하’. -/
abbrev bound119 (years : Nat) : Prop :=
  years ≤ 1

/-- 제119조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount119 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제120조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem120 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제121조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare121 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제122조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount122p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제122조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem122p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제122조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount122p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제122조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem122p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제122조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount122p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.IntegratedTransport
