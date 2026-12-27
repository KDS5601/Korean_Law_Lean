import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자연환경보전법 -/

namespace KoreanLaw.NatureConservation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자연환경» : LegalTerm .natureConservation :=
  ⟨"자연환경", "제2조제1호", "“자연환경”이라 함은 지하ㆍ지표(해양을 제외한다) 및 지상의 모든 생물과 이들을 둘러싸고 있는 비생물적인 것을 포함한 자연의 상태(생태계 및 자연경관을 포함한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«자연환경보전» : LegalTerm .natureConservation :=
  ⟨"자연환경보전", "제2조제2호", "“자연환경보전”이라 함은 자연환경을 체계적으로 보존ㆍ보호 또는 복원하고 생물다양성을 높이기 위하여 자연을 조성하고 관리하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«자연환경의 지속가능한 이용» : LegalTerm .natureConservation :=
  ⟨"자연환경의 지속가능한 이용", "제2조제3호", "“자연환경의 지속가능한 이용”이라 함은 현재와 장래의 세대가 동등한 기회를 가지고 자연환경을 이용하거나 혜택을 누릴 수 있도록 하는 것을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«자연보호운동» : LegalTerm .natureConservation :=
  ⟨"자연보호운동", "제2조제3호의2", "“자연보호운동”이란 생물다양성 증진, 자연환경의 보호 및 지속가능한 이용을 위한 운동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«자연생태» : LegalTerm .natureConservation :=
  ⟨"자연생태", "제2조제4호", "“자연생태”라 함은 자연의 상태에서 이루어진 지리적 또는 지질적 환경과 그 조건 아래에서 생물이 생활하고 있는 모든 현상을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«생태계» : LegalTerm .natureConservation :=
  ⟨"생태계", "제2조제5호", "“생태계”란 식물ㆍ동물 및 미생물 군집(群集)들과 무생물 환경이 기능적인 단위로 상호작용하는 역동적인 복합체를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«소생태계» : LegalTerm .natureConservation :=
  ⟨"소생태계", "제2조제6호", "“소(小)생태계”라 함은 생물다양성을 높이고 야생동ㆍ식물의 서식지간의 이동가능성 등 생태계의 연속성을 높이거나 특정한 생물종의 서식조건을 개선하기 위하여 조성하는 생물서식공간을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«생물다양성» : LegalTerm .natureConservation :=
  ⟨"생물다양성", "제2조제7호", "“생물다양성”이라 함은 육상생태계 및 수생생태계(해양생태계는 제외한다)와 이들의 복합생태계를 포함하는 모든 원천에서 발생한 생물체의 다양성을 말하며, 종내(種內)ㆍ종간(種間) 및 생태계의 다양성을 포함한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«생태축» : LegalTerm .natureConservation :=
  ⟨"생태축", "제2조제8호", "“생태축”이라 함은 전국 또는 지역 단위에서 생물다양성을 증진시키고 생태계 기능의 연속성을 위하여 생태적으로 중요한 지역 또는 생태적 기능의 유지가 필요한 지역을 연결하는 생태적 서식공간을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«생태통로» : LegalTerm .natureConservation :=
  ⟨"생태통로", "제2조제9호", "“생태통로”란 도로ㆍ댐ㆍ수중보(水中洑)ㆍ하굿둑 등으로 인하여 야생동ㆍ식물의 서식지가 단절되거나 훼손 또는 파괴되는 것을 방지하고 야생동ㆍ식물의 이동 등 생태계의 연속성 유지를 위하여 설치하는 인공 구조물ㆍ식생 등의 생태적 공간을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«자연경관» : LegalTerm .natureConservation :=
  ⟨"자연경관", "제2조제10호", "“자연경관”이라 함은 자연환경적 측면에서 시각적ㆍ심미적인 가치를 가지는 지역ㆍ지형 및 이에 부속된 자연요소 또는 사물이 복합적으로 어우러진 자연의 경치를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«대체자연» : LegalTerm .natureConservation :=
  ⟨"대체자연", "제2조제11호", "“대체자연”이라 함은 기존의 자연환경과 유사한 기능을 수행하거나 보완적 기능을 수행하도록 하기 위하여 조성하는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«생태ㆍ경관보전지역» : LegalTerm .natureConservation :=
  ⟨"생태ㆍ경관보전지역", "제2조제12호", "“생태ㆍ경관보전지역”이라 함은 생물다양성이 풍부하여 생태적으로 중요하거나 자연경관이 수려하여 특별히 보전할 가치가 큰 지역으로서 제12조 및 제13조제3항에 따라 기후에너지환경부장관이 지정ㆍ고시하는 지역을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«자연유보지역» : LegalTerm .natureConservation :=
  ⟨"자연유보지역", "제2조제13호", "“자연유보지역”이라 함은 사람의 접근이 사실상 불가능하여 생태계의 훼손이 방지되고 있는 지역중 군사목적을 위하여 이용되는 외에는 특별한 용도로 사용되지 아니하는 무인도로서 대통령령으로 정하는 지역과 관할권이 대한민국에 속하는 날부터 2년간의 비무장지대를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«생태ㆍ자연도» : LegalTerm .natureConservation :=
  ⟨"생태ㆍ자연도", "제2조제14호", "“생태ㆍ자연도”라 함은 산ㆍ하천ㆍ내륙습지ㆍ호소(湖沼)ㆍ농지ㆍ도시 등에 대하여 자연환경을 생태적 가치, 자연성, 경관적 가치 등에 따라 등급화하여 제34조에 따라 작성된 지도를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«자연자산» : LegalTerm .natureConservation :=
  ⟨"자연자산", "제2조제15호", "“자연자산”이라 함은 인간의 생활이나 경제활동에 이용될 수 있는 유형ㆍ무형의 가치를 가진 자연상태의 생물과 비생물적인 것의 총체를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«생물자원» : LegalTerm .natureConservation :=
  ⟨"생물자원", "제2조제16호", "“생물자원”이란 「생물다양성 보전 및 이용에 관한 법률」 제2조제3호에 따른 생물자원을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«생태마을» : LegalTerm .natureConservation :=
  ⟨"생태마을", "제2조제17호", "“생태마을”이라 함은 생태적 기능과 수려한 자연경관을 보유하고 이를 지속가능하게 보전ㆍ이용할 수 있는 역량을 가진 마을로서 기후에너지환경부장관 또는 지방자치단체의 장이 제42조에 따라 지정한 마을을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«생태관광» : LegalTerm .natureConservation :=
  ⟨"생태관광", "제2조제18호", "“생태관광”이란 생태계가 특히 우수하거나 자연경관이 수려한 지역에서 자연자산의 보전 및 현명한 이용을 통하여 환경의 중요성을 체험할 수 있는 자연친화적인 관광을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«자연환경복원사업» : LegalTerm .natureConservation :=
  ⟨"자연환경복원사업", "제2조제19호", "“자연환경복원사업”이란 훼손된 자연환경의 구조와 기능을 회복시키는 사업으로서 다음 각 호에 해당하는 사업을 말한다. 다만, 다른 관계 중앙행정기관의 장이 소관 법률에 따라 시행하는 사업은 제외한다.\n가. 생태ㆍ경관보전지역에서의 자연생태ㆍ자연경관과 생물다양성 보전ㆍ관리를 위한 사업\n나. 도시지역 생태계의 연속성 유지 또는 생태계 기능의 향상을 위한 사업\n다. 단절된 생태계의 연결 및 야생동물의 이동을 위하여 생태통로 등을 설치하는 사업\n라. 「습지보전법」 제3조제3항의 습지보호지역등(내륙습지로 한정한다)에서의 훼손된 습지를 복원하는 사업\n마. 그 밖에 훼손된 자연환경 및 생태계를 복원하기 위한 사업으로서 대통령령으로 정하는 사업"⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«자연경관심의위원회» : Institution .natureConservation :=
  ⟨"자연경관심의위원회", "제29조제1항", .required, "지방환경관서의 장이 제28조에 따른 협의를 요청받는 경우 이에 관한 전문적이고 효율적인 검토ㆍ심의를 위하여 지방환경관서의 장 소속하에 자연경관심의위원회를 둔다."⟩

/-- 제55조제1항. 설치 선언. -/
def «설치».«한국자연환경보전협회» : Institution .natureConservation :=
  ⟨"한국자연환경보전협회", "제55조제1항", .required, "자연환경보전을 위한 다음의 사업을 하기 위하여 한국자연환경보전협회(이하 “협회”라 한다)를 둔다.\n1. 자연환경의 실태 및 보전방안에 관한 조사ㆍ연구\n2. 훼손된 생태계나 종의 복원, 소생태계의 조성 등 생물다양성의 보전\n3. 자연환경보전에 관한 영상물의 제작 및 출판 등 자연교육과 홍보"⟩

/-- 제55조의2제1항. 설치 선언. -/
def «설치».«생태관광협회» : Institution .natureConservation :=
  ⟨"생태관광협회", "제55조의2제1항", .optional, "생태관광 사업자, 생태관광 관련 단체 및 그 밖에 생태관광 관련 업무에 종사하는 자는 생태관광의 육성에 필요한 다음 각 호의 사업을 수행하기 위하여 기후에너지환경부장관의 허가를 받아 생태관광협회를 설립할 수 있다.\n1. 생태관광에 적합한 지역 및 탐방프로그램의 조사ㆍ연구\n2. 생태관광 관련 국제협력업무\n3. 그 밖에 생태관광 육성을 위하여 필요한 사업"⟩

/-- 제60조제1항. 설치 선언. -/
def «설치».«자연환경학습원» : Institution .natureConservation :=
  ⟨"자연환경학습원", "제60조제1항", .optional, "시ㆍ도지사나 「지방자치법」 제198조제1항에 따른 서울특별시ㆍ광역시 및 특별자치시를 제외한 인구 50만 이상 대도시(이하 이 조에서 “대도시”라 한다)의 장은 제5조에 따른 자연보호운동 활성화 및 국민들에 대한 자연환경보전 중요성의 인식증진 등을 위하여 시ㆍ도지사와 대도시의 장 소속으로 자연환경교육ㆍ연수ㆍ홍보 등의 기능을 수행하는 자연환경학습원을 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제47조제2항. 제1항의 통보 수령 후 생태계보전부담금 부과액·납부기한 등 통지. -/
abbrev charge (amount deadline withinMonth : Prop) : Prop :=
  amount ∧ deadline ∧ withinMonth

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 자연환경보전기본계획의 수립 중 ‘10년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 10

/-- 제10조제3항. 자연환경보전기본계획의 시행 중 ‘2년마다’. -/
abbrev cycle10p3 (years : Nat) : Prop :=
  years = 2

/-- 제13조제2항. 생태ㆍ경관보전지역의 지정ㆍ변경절차 중 ‘30일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제1항제2호. 생태ㆍ경관보전지역에서의 행위제한 등 중 ‘2배 이상’. -/
abbrev bound15p1i2 (multiple : Nat) : Prop :=
  multiple ≥ 2

/-- 제15조제2항. 생태ㆍ경관보전지역에서의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제16조의2제1항. 생태ㆍ경관보전지역의 출입제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의2제2항. 생태ㆍ경관보전지역의 출입제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제24조제2항. 시ㆍ도 생태ㆍ경관보전지역 지정절차 등 중 ‘30일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제1항. 자연환경조사 중 ‘5년마다’. -/
abbrev cycle30p1 (years : Nat) : Prop :=
  years = 5

/-- 제30조제2항. 자연환경조사 중 ‘2년마다’. -/
abbrev cycle30p2 (years : Nat) : Prop :=
  years = 2

/-- 제34조제5항. 생태ㆍ자연도의 작성ㆍ활용 중 ‘14일 이상’. -/
abbrev bound34p5 (days : Nat) : Prop :=
  days ≥ 14

/-- 제34조의2제1항. 도시생태현황지도의 작성ㆍ활용 중 ‘5년마다’. -/
abbrev cycle34s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제34조의2제3항. 도시생태현황지도의 작성ㆍ활용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제41조의3제3항. 우수생태관광프로그램 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조의3제3항제3호. 우수생태관광프로그램 인증 중 ‘1년 이내’. -/
abbrev bound41s3p3i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조의3제3항제3호. 우수생태관광프로그램 인증 중 ‘1년 이상’. -/
abbrev bound41s3p3i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제41조의6제1항. 생태관광지역의 관리ㆍ운영 평가 등 중 ‘3년마다’. -/
abbrev cycle41s6p1 (years : Nat) : Prop :=
  years = 3

/-- 제43조의2제1항. 도시생태 복원사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조의3제3항. 자연환경복원사업의 시행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조의4제2항. 자연환경복원사업계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems45s4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제45조의7제1항. 자연환경복원사업의 민간참여 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조의8제3항. 우수 자연환경복원사업 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조의9제5항. 자연환경복원지원센터의 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s9p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제1항. 사업 인ㆍ허가등의 통보 중 ‘20일 이내’. -/
abbrev bound47p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제47조제2항. 사업 인ㆍ허가등의 통보 중 ‘1개월 이내’. -/
abbrev bound47p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제48조제1항. 생태계보전부담금의 강제징수 중 ‘30일 이상’. -/
abbrev bound48p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제48조의2제1항. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제50조의2제4항. 자연환경보전사업 대행자 등록 등 중 ‘2회 이상’. -/
abbrev bound50s2p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제50조의3. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조의4제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조의4제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound50s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제50조의4제1항제3호. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound50s4p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제53조제2항. 손실보상 중 ‘3개월 이내’. -/
abbrev bound53p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제59조의3제1항. 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem59s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제59조의3제1항제3호. 지정의 취소 중 ‘1년 이상’. -/
abbrev bound59s3p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제63조. 벌칙 중 ‘3년 이하’. -/
abbrev bound63 (years : Nat) : Prop :=
  years ≤ 3

/-- 제63조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제64조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조. 벌칙 중 ‘2년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제65조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare65 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제66조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제66조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제66조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount66p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.NatureConservation
