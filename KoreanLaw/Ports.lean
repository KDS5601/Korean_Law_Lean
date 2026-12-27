import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항만법 -/

namespace KoreanLaw.Ports

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«항만» : LegalTerm .ports :=
  ⟨"항만", "제2조제1호", "“항만”이란 선박의 출입, 사람의 승선ㆍ하선, 화물의 하역ㆍ보관 및 처리, 해양친수활동 등을 위한 시설과 화물의 조립ㆍ가공ㆍ포장ㆍ제조 등 부가가치 창출을 위한 시설이 갖추어진 곳을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«무역항» : LegalTerm .ports :=
  ⟨"무역항", "제2조제2호", "“무역항”이란 국민경제와 공공의 이해(利害)에 밀접한 관계가 있고, 주로 외항선이 입항ㆍ출항하는 항만으로서 제3조제1항에 따라 대통령령으로 정하는 항만을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연안항» : LegalTerm .ports :=
  ⟨"연안항", "제2조제3호", "“연안항”이란 주로 국내항 간을 운항하는 선박이 입항ㆍ출항하는 항만으로서 제3조제1항에 따라 대통령령으로 정하는 항만을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«항만구역» : LegalTerm .ports :=
  ⟨"항만구역", "제2조제4호", "“항만구역”이란 항만의 수상구역과 육상구역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«항만시설» : LegalTerm .ports :=
  ⟨"항만시설", "제2조제5호", "“항만시설”이란 다음 각 목의 어느 하나에 해당하는 시설을 말한다. 이 경우 다음 각 목의 시설이 항만구역 밖에 있는 경우에는 해양수산부장관이 지정ㆍ고시하는 시설로 한정한다.\n가. 기본시설\n1) 항로, 정박지, 소형선 정박지, 선회장(旋回場) 등 수역시설(水域施設)\n2) 방파제, 방사제(防砂堤), 파제제(波除堤), 방조제, 도류제(導流堤), 갑문, 호안(해안보호둑을 말한다) 등 외곽시설\n3) 도로, 교량, 철도, 궤도, 운하 등 임항교통시설(臨港交通施設)\n4) 안벽, 소형선 부두, 잔교(棧橋: 선박이 부두에 닿도록 구름다리 형태로 만든 구조물), 부잔교(浮棧橋: 선박을 매어두거나 선박이 부두에 닿도록 물 위에 띄워 만든 구조물), 돌핀(계선말뚝을 말한다), 선착장, 램프(경사식 진출입로를 말한다) 등 계류시설(繫留施設)\n나. 기능시설\n1) 선박의 입항ㆍ출항을 위한 항로표지ㆍ신호ㆍ조명ㆍ항무통신(港務通信)에 관련된 시설 등 항행 보조시설\n2) 고정식 또는 이동식 하역장비, 화물 이송시설, 배관시설 등 하역시설\n3) 대기실, 여객승강용 시설, 소하물 취급소 등 여객이용시설\n4) 창고, 야적장, 컨테이너 장치장(藏置場) 및 컨테이너 조작장, 사일로[시멘트, 곡물 등 산적화물(散積貨物)의 저장시설을 말한다], 유류(油類)저장시설, 가스저장시설, 화물터미널 등 화물의 유통시설과 판매시설\n5) 선박을 위한 연료공급시설과 급수시설, 얼음 생산 및 공급 시설 등 선박보급시설\n6) 항만의 관제(管制)ㆍ정보통신ㆍ홍보ㆍ보안에 관련된 시설\n7) 항만시설용 부지\n8) 「어촌ㆍ어항법」 제2조제5호나목의 기능시설[제21조제3호에 따른 어항구(漁港區)(이하 이 조에서 “어항구”라 한다)에 있는 것으로 한정한다]\n9) 「어촌ㆍ어항법」 제2조제5호다목의 어항편익시설(어항구에 있는 것으로 한정한다)\n10) 방음벽, 방진망(防塵網), 수림대(樹林帶) 등 공해방지시설\n다. 지원시설\n1) 보관창고, 집배송장, 복합화물터미널, 정비고 등 배후유통시설\n2) 선박기자재, 선용품(船用品) 등을 보관ㆍ판매ㆍ전시 등을 하기 위한 시설\n3) 화물의 조립ㆍ가공ㆍ포장ㆍ제조 등을 위한 시설\n4) 공공서비스의 제공, 시설관리 등을 위한 항만 관련 업무용 시설\n5) 항만시설을 사용하는 사람, 항만시설 인근 지역의 주민, 여객 등 항만을 이용하는 사람 및 항만에서 일하는 사람을 위한 휴게소ㆍ숙박시설ㆍ진료소 등 「공공보건의료에 관한 법률」 제2조제3호에 따른 공공보건의료기관ㆍ위락시설ㆍ연수장ㆍ주차장ㆍ차량통관장 등 후생복지시설과 편의제공시설\n6) 항만 관련 산업의 기술개발이나 벤처산업 지원 등을 위한 연구시설\n7) 신ㆍ재생에너지의 생산ㆍ저장ㆍ유통 관련 시설, 자원순환시설 및 기후변화 대응 방재시설 등 탄소중립 항만의 건설을 위한 시설\n8) 그 밖에 항만기능을 지원하기 위한 시설로서 해양수산부령으로 정하는 것\n라. 항만친수시설(港灣親水施設)\n1) 낚시터, 유람선, 낚시어선, 모터보트, 요트, 윈드서핑용 선박 등을 수용할 수 있는 해양레저용 시설\n2) 해양박물관, 어촌민속관, 해양유적지, 공연장, 학습장, 갯벌체험장 등 해양 문화ㆍ교육 시설\n3) 해양전망대, 산책로, 해안 녹지, 조경(造景)시설 등 해양공원시설\n4) 인공해변ㆍ인공습지 등 준설토(浚渫土)를 재활용하여 조성한 인공시설\n마. 항만배후단지\n바. 중앙항만정책심의회의 심의를 거쳐 해양수산부장관이 지정ㆍ고시하는 시설"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«관리청» : LegalTerm .ports :=
  ⟨"관리청", "제2조제6호", "“관리청”이란 항만의 개발 및 관리에 관한 행정업무를 수행하는 다음 각 목의 구분에 따른 행정관청을 말한다.\n가. 제3조제2항제1호 및 제3항제1호에 따른 국가관리무역항 및 국가관리연안항: 해양수산부장관\n나. 제3조제2항제2호 및 제3항제2호에 따른 지방관리무역항 및 지방관리연안항: 특별시장ㆍ광역시장ㆍ도지사 또는 특별자치도지사(이하 “시ㆍ도지사”라 한다)"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«항만개발사업» : LegalTerm .ports :=
  ⟨"항만개발사업", "제2조제7호", "“항만개발사업”이란 항만시설(항만구역 밖에 설치하려는 제5호 각목의 어느 하나에 해당하는 시설로서 장래에 해양수산부장관이 항만시설로 지정ㆍ고시할 예정인 시설을 포함한다)의 신설ㆍ개축ㆍ보강ㆍ유지ㆍ보수(補修) 및 준설 등을 하는 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«항만물류» : LegalTerm .ports :=
  ⟨"항만물류", "제2조제8호", "“항만물류”란 항만에서 화물이 공급자로부터 수요자에게 전달될 때까지 이루어지는 운송ㆍ보관ㆍ하역 및 포장 등 일련의 처리과정을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«항만물류통합정보체계» : LegalTerm .ports :=
  ⟨"항만물류통합정보체계", "제2조제9호", "“항만물류통합정보체계”란 관리청 및 항만을 이용하는 자가 항만물류비의 절감 및 각종 정보의 실시간 획득 등을 위하여 항만이용 및 항만물류의 과정에서 발생하는 정보를 정보통신망을 이용하여 상호교환ㆍ처리 및 활용하는 체계를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«항만건설통합정보체계» : LegalTerm .ports :=
  ⟨"항만건설통합정보체계", "제2조제10호", "“항만건설통합정보체계”란 관리청 및 항만개발사업 관련자가 신속한 행정업무처리와 비용 절감 등을 통하여 항만개발사업의 전반적인 효율을 높이기 위하여 항만개발사업의 계획ㆍ설계ㆍ계약ㆍ시공ㆍ유지 및 관리의 과정에서 발생하는 정보를 정보통신망을 이용하여 상호교환ㆍ처리 및 활용하는 체계를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«항만배후단지» : LegalTerm .ports :=
  ⟨"항만배후단지", "제2조제11호", "“항만배후단지”란 항만구역 또는 제6조제1항제8호에 따른 항만시설 설치 예정지역에 지원시설 및 항만친수시설을 집단적으로 설치하고 이들 시설의 기능 제고를 위하여 일반업무시설ㆍ판매시설ㆍ주거시설 등 대통령령으로 정하는 시설을 설치함으로써 항만의 부가가치와 항만 관련 산업의 활성화를 도모하며, 항만을 이용하는 사람의 편익을 꾀하기 위하여 제45조에 따라 지정한 구역을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«항만배후단지개발사업» : LegalTerm .ports :=
  ⟨"항만배후단지개발사업", "제2조제12호", "“항만배후단지개발사업”이란 항만배후단지를 개발하는 사업을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«기반시설» : LegalTerm .ports :=
  ⟨"기반시설", "제2조제13호", "“기반시설”이란 「국토의 계획 및 이용에 관한 법률」 제2조제6호에 따른 기반시설을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«공공시설» : LegalTerm .ports :=
  ⟨"공공시설", "제2조제14호", "“공공시설”이란 「국토의 계획 및 이용에 관한 법률」 제2조제13호에 따른 공공시설을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«입주기업체» : LegalTerm .ports :=
  ⟨"입주기업체", "제2조제15호", "“입주기업체”란 제45조제1호에 따른 1종 항만배후단지에 입주하기 위하여 제71조에 따라 입주계약을 체결한 자를 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«중앙항만정책심의회» : Institution .ports :=
  ⟨"중앙항만정책심의회", "제4조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 해양수산부장관 소속으로 중앙항만정책심의회(이하 “중앙심의회”라 한다)를 둔다.\n1. 제2조제5호바목에 따른 항만시설의 종류와 범위에 관한 사항\n2. 제3조에 따른 항만의 구분 및 그 위치 등에 관한 사항\n3. 제5조 및 제7조에 따른 항만기본계획의 수립 및 변경에 관한 사항\n4. 제36조에 따른 항만시설 기술기준의 구축ㆍ운영에 관한 사항\n5. 제37조에 따른 항만시설 관련 신기술의 적용 장려 및 시험시공 지원에 관한 사항\n6. 제44조에 따른 항만배후단지개발 종합계획의 수립 및 변경에 관한 사항\n7. 제45조 및 제46조에 따른 항만배후단지의 지정 및 변경에 관한 사항\n8. 제49조에 따른 항만배후단지의 지정해제에 관한 사항\n9. 다른 법률에서 중앙심의회의 심의사항으로 정하고 있는 사항\n10. 그 밖에 항만의 개발ㆍ정비 및 관리ㆍ운영에 관하여 해양수산부장관이 심의에 부치는 사항"⟩

/-- 제4조제2항. 설치 선언. -/
def «설치».«분과심의회» : Institution .ports :=
  ⟨"분과심의회", "제4조제2항", .optional, "중앙심의회의 심의를 효율적으로 수행하기 위하여 대통령령으로 정하는 바에 따라 중앙심의회에 분과심의회를 둘 수 있다. 이 경우 분과심의회에서 심의한 사항은 중앙심의회에서 심의한 것으로 본다."⟩

/-- 제4조제3항. 설치 선언. -/
def «설치».«지방항만심의회» : Institution .ports :=
  ⟨"지방항만심의회", "제4조제3항", .required, "제104조제1항에 따라 권한을 위임받은 기관의 장(이하 이 조에서 “수임기관의 장”이라 한다)의 자문에 응하고, 중앙심의회의 소관 사항 중 위임한 사항을 심의하기 위하여 수임기관의 장 소속으로 지방항만심의회를 둔다."⟩

/-- 제64조제1항. 설치 선언. -/
def «설치».«입주자협의회» : Institution .ports :=
  ⟨"입주자협의회", "제64조제1항", .optional, "해양수산부장관이 제59조에 따라 공사완료의 공고를 한 경우 입주기업체 등 해당 항만배후단지의 입주자 및 입주예정자는 항만배후단지의 효율적인 관리를 위하여 입주자협의회를 구성할 수 있다."⟩

/-- 제102조제1항. 설치 선언. -/
def «설치».«한국항만협회» : Institution .ports :=
  ⟨"한국항만협회", "제102조제1항", .optional, "항만건설 관련자는 항만건설에 관한 조사ㆍ연구 및 기술개발과 항만건설 관련 정보의 공동활용 촉진 등 항만건설산업의 건전한 발전을 위하여 해양수산부장관의 승인을 받아 한국항만협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제44조제1항. 항만배후단지개발 종합계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제5항. 항만기본계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 항만기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제1항. 항만기본계획의 변경 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제3항. 항만개발사업의 시행자 등 중 각 호의 결합(모두). -/
abbrev allItems9p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조제3항제5호. 항만개발사업의 시행자 등 중 ‘500억원 이상’(원 단위). -/
abbrev amount9p3i5 (won : Nat) : Prop :=
  won ≥ 50000000000

/-- 제9조제4항. 항만개발사업의 시행자 등 중 ‘20일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제9조제4항. 항만개발사업의 시행자 등 중 ‘14일 이내’. -/
abbrev bound9p4n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제10조제4항. 항만개발사업실시계획의 수립과 승인 등 중 각 호의 결합(모두). -/
abbrev allItems10p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제10조제6항. 항만개발사업실시계획의 수립과 승인 등 중 ‘1년 이내’. -/
abbrev bound10p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조. 비관리청의 항만개발사업 시행 중 ‘1년 이내’. -/
abbrev bound11 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제1항. 토지의 매도청구 중 ‘1년 이내’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제1항. 비귀속 토지ㆍ항만시설의 양도제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항. 비귀속 토지ㆍ항만시설의 양도제한 등 중 ‘15일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제32조제1항. 시설장비의 자체점검 등 중 ‘1회 이상’. -/
abbrev bound32p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제32조제1항. 시설장비의 자체점검 등 중 ‘매년’의 주기. -/
abbrev annual32p1 (years : Nat) : Prop :=
  years = 1

/-- 제34조제1항. 검사의 면제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제4항. 검사업무의 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제4항. 검사업무의 대행 중 ‘6개월 이내’. -/
abbrev bound35p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제4항제4호. 검사업무의 대행 중 ‘3개월 이상’. -/
abbrev bound35p4i4 (months : Nat) : Prop :=
  months ≥ 3

/-- 제35조제5항. 검사업무의 대행 중 ‘1회 이상’. -/
abbrev bound35p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제35조제5항. 검사업무의 대행 중 ‘매년’의 주기. -/
abbrev annual35p5 (years : Nat) : Prop :=
  years = 1

/-- 제40조. 항만건설장비의 조종 자격요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 항만시설의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제1항. 항만배후단지개발 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle44p1 (years : Nat) : Prop :=
  years = 5

/-- 제44조제2항. 항만배후단지개발 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems44p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제46조제2항. 항만배후단지개발계획 중 각 호의 결합(모두). -/
abbrev allItems46p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제49조제2항. 항만배후단지의 지정해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제3항. 항만배후단지개발사업의 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조제3항제1호. 항만배후단지개발사업의 시행자 중 ‘2년 이내’. -/
abbrev bound50p3i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제50조제3항제2호. 항만배후단지개발사업의 시행자 중 ‘1년 이내’. -/
abbrev bound50p3i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제51조제2항. 항만배후단지개발사업실시계획의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems51p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제51조제5항. 항만배후단지개발사업실시계획의 승인 등 중 ‘14일 이상’. -/
abbrev bound51p5 (days : Nat) : Prop :=
  days ≥ 14

/-- 제54조제1항. 원형지의 공급과 개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제1항. 원형지의 공급과 개발 중 ‘3분의 1 이내’. -/
abbrev ratio54p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 1 * base

/-- 제54조제7항. 원형지의 공급과 개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제8항. 원형지의 공급과 개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조제3항. 국공유지의 처분제한 등 중 ‘30일 이내’. -/
abbrev bound55p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제61조제1항. 토지의 매도청구 중 ‘1년 이내’. -/
abbrev bound61p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제63조제1항. 개발이익의 재투자 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제3항. 관리기관의 지정 등 중 ‘2인 이상’. -/
abbrev bound66p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제68조제2항. 1종 항만배후단지관리계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems68p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제69조제1항. 입주자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제70조. 우선입주 중 각 호의 결합(어느 하나). -/
abbrev anyItem70 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조제2항. 입주계약의 해지 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제83조제1항. 법령위반 등에 대한 처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8

/-- 제83조제1항제4호. 법령위반 등에 대한 처분 등 중 ‘1년 이내’. -/
abbrev bound83p1i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제84조. 공익을 위한 처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제1항. 보고 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제1항. 장기체류 화물의 처리 중 ‘2개월 이상’. -/
abbrev bound86p1 (months : Nat) : Prop :=
  months ≥ 2

/-- 제86조제1항. 장기체류 화물의 처리 중 ‘2개월 이상’. -/
abbrev bound86p1n2 (months : Nat) : Prop :=
  months ≥ 2

/-- 제86조제1항. 장기체류 화물의 처리 중 ‘1개월 이내’. -/
abbrev bound86p1n3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제86조제1항. 장기체류 화물의 처리 중 ‘1개월 이내’. -/
abbrev bound86p1n4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제86조제3항. 장기체류 화물의 처리 중 ‘2개월 이상’. -/
abbrev bound86p3 (months : Nat) : Prop :=
  months ≥ 2

/-- 제93조제4항. 공용부담으로 발생한 손실의 보상 중 ‘30일 이내’. -/
abbrev bound93p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제96조제1항. 다른 국가사업과의 관계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem96p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조제2항. 행위 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제98조제2항. 관련 인가ㆍ허가 등의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제98조제3항. 관련 인가ㆍ허가 등의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제100조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem100 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제107조. 벌칙 중 ‘5년 이하’. -/
abbrev bound107 (years : Nat) : Prop :=
  years ≤ 5

/-- 제107조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount107 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제108조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem108 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제108조. 벌칙 중 ‘3년 이하’. -/
abbrev bound108 (years : Nat) : Prop :=
  years ≤ 3

/-- 제108조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount108 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제109조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem109 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제109조. 벌칙 중 ‘2년 이하’. -/
abbrev bound109 (years : Nat) : Prop :=
  years ≤ 2

/-- 제109조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount109 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제110조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem110 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제110조. 벌칙 중 ‘1년 이하’. -/
abbrev bound110 (years : Nat) : Prop :=
  years ≤ 1

/-- 제110조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount110 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제111조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare111 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제113조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem113p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제113조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount113p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제113조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount113p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Ports
