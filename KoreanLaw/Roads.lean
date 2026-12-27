import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도로법 -/

namespace KoreanLaw.Roads

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도로» : LegalTerm .roads :=
  ⟨"도로", "제2조제1호", "“도로”란 차도, 보도(步道), 자전거도로, 측도(側道), 터널, 교량, 육교 등 대통령령으로 정하는 시설로 구성된 것으로서 제10조에 열거된 것을 말하며, 도로의 부속물을 포함한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도로의 부속물» : LegalTerm .roads :=
  ⟨"도로의 부속물", "제2조제2호", "“도로의 부속물”이란 도로관리청이 도로의 편리한 이용과 안전 및 원활한 도로교통의 확보, 그 밖에 도로의 관리를 위하여 설치하는 다음 각 목의 어느 하나에 해당하는 시설 또는 공작물을 말한다.\n가. 주차장, 버스정류시설, 휴게시설 등 도로이용 지원시설\n나. 시선유도표지, 중앙분리대, 과속방지시설, 방호울타리 등 도로안전시설\n다. 통행료 징수시설, 도로관제시설, 도로관리사업소 등 도로관리시설\n라. 도로표지 및 교통량 측정시설 등 교통관리시설\n마. 낙석방지시설, 제설시설, 식수대 등 도로에서의 재해 예방 및 구조 활동, 도로환경의 개선ㆍ유지 등을 위한 도로부대시설\n바. 그 밖에 도로의 기능 유지 등을 위한 시설로서 대통령령으로 정하는 시설"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국가도로망» : LegalTerm .roads :=
  ⟨"국가도로망", "제2조제3호", "“국가도로망”이란 제10조 각 호에 따른 고속국도와 일반국도, 지방도 등이 상호 유기적인 기능을 발휘할 수 있도록 체계적으로 구성한 도로망을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국가간선도로망» : LegalTerm .roads :=
  ⟨"국가간선도로망", "제2조제4호", "“국가간선도로망”이란 전국적인 도로망의 근간이 되는 노선으로서 제10조제1호에 따른 고속국도와 같은 조 제2호에 따른 일반국도를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«도로관리청» : LegalTerm .roads :=
  ⟨"도로관리청", "제2조제5호", "“도로관리청”이란 도로에 관한 계획, 건설, 관리의 주체가 되는 기관으로서 도로의 구분에 따라 제23조에서 규정하는 다음 각 목의 어느 하나에 해당하는 기관을 말한다.\n가. 국토교통부장관\n나. 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사ㆍ시장ㆍ군수 또는 자치구의 구청장(이하 “행정청”이라 한다)"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«도로구역» : LegalTerm .roads :=
  ⟨"도로구역", "제2조제6호", "“도로구역”이란 도로를 구성하는 일단의 토지로서 제25조에 따라 결정된 구역을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«도로공사» : LegalTerm .roads :=
  ⟨"도로공사", "제2조제7호", "“도로공사”란 도로의 신설, 확장, 개량 및 보수(補修) 등을 하는 공사를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«도로의 유지ㆍ관리» : LegalTerm .roads :=
  ⟨"도로의 유지ㆍ관리", "제2조제8호", "“도로의 유지ㆍ관리”란 도로의 기능을 유지하기 위하여 필요한 일반적인 도로관리(경미한 도로의 보수 공사 등을 포함한다) 활동을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«타공작물» : LegalTerm .roads :=
  ⟨"타공작물", "제2조제9호", "“타공작물”이란 도로와 그 효용을 함께 발휘하는 둑, 호안(護岸), 철도 또는 궤도용의 교량, 횡단도로, 가로수, 그 밖에 대통령령으로 정하는 공작물을 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«도로정책심의위원회» : Institution .roads :=
  ⟨"도로정책심의위원회", "제9조제1항", .required, "도로정책에 관한 다음 각 호의 사항을 심의하기 위하여 국토교통부장관 소속으로 도로정책심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 종합계획의 수립 및 변경에 관한 사항\n2. 국토교통부장관이 수립하는 건설ㆍ관리계획의 수립 및 변경에 관한 사항\n3. 건설ㆍ관리계획의 조정에 관한 사항\n4. 대도시권 교통혼잡도로 개선사업계획의 수립 및 변경에 관한 사항\n5. 국토교통부장관이 지정ㆍ고시하는 도로의 노선 지정에 관한 사항\n6. 국가가 관리하는 유료도로의 통행료 조정에 관한 사항\n7. 장기간 지연되고 있는 도로와 관련된 사업 중 대통령령으로 정하는 요건에 해당하는 도로에 관련된 사업의 재평가에 관한 사항\n8. 그 밖에 도로정책에 관한 중요한 사항으로서 국토교통부장관이 심의를 요청하는 사항"⟩

/-- 제105조제1항. 설치 선언. -/
def «설치».«도로협회» : Institution .roads :=
  ⟨"도로협회", "제105조제1항", .optional, "도로와 관련된 사업을 경영하는 자 또는 이와 관련된 업무에 종사하는 자는 제4항 각 호의 사업을 추진하기 위하여 도로협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제66조제5항. 일반경쟁 점용료 산정. 입찰액과 제4항 산정액의 세 배 중 작은 금액. -/
abbrev tenderFee (offered standard charged : Nat) : Prop :=
  charged = min offered (3 * standard)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 국가도로망종합계획의 수립 중 ‘10년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 10

/-- 제5조제3항. 국가도로망종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item9s2 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item9s2 ∧ item10

/-- 제5조제6항. 국가도로망종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p6 (years : Nat) : Prop :=
  years = 5

/-- 제6조제1항. 도로건설ㆍ관리계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제3항. 도로건설ㆍ관리계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제8조제1항. 대도시권 교통혼잡도로 개선 중 ‘5년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 대도시권 교통혼잡도로 개선 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제8조제4항. 대도시권 교통혼잡도로 개선 중 ‘매년’의 주기. -/
abbrev annual8p4 (years : Nat) : Prop :=
  years = 1

/-- 제8조제7항. 대도시권 교통혼잡도로 개선 중 ‘5년마다’. -/
abbrev cycle8p7 (years : Nat) : Prop :=
  years = 5

/-- 제9조제2항. 도로정책심의위원회의 설치 및 구성 중 ‘25명 이내’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제9조제4항. 도로정책심의위원회의 설치 및 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 고속국도 또는 일반국도의 지선 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조. 특별시도ㆍ광역시도의 지정ㆍ고시 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 지방도의 지정ㆍ고시 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조. 군도의 지정ㆍ고시 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제2항. 도로 노선의 지정ㆍ고시 방법 등 중 각 호의 결합(모두). -/
abbrev allItems19p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제21조의2제1항. 도로 노선 지정ㆍ변경 또는 폐지의 타당성 검토 등 중 ‘5년마다’. -/
abbrev cycle21s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제27조제2항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제3항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제4항. 행위제한 등 중 ‘15일 이내’. -/
abbrev bound27p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제27조제8항. 행위제한 등 중 ‘5년 이내’. -/
abbrev bound27p8 (years : Nat) : Prop :=
  years ≤ 5

/-- 제34조제1항. 부대공사의 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 접도구역에 있는 토지의 매수청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제2항. 접도구역에 있는 토지의 매수청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제1항. 매수청구의 절차 등 중 ‘2개월 이내’. -/
abbrev bound42p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제48조제1항. 자동차전용도로의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의2제1항. 관광도로의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems48s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제48조의2제8항. 관광도로의 지정 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48s2p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제50조의2제1항. 사고 예방과 소음 저감을 위한 배수성ㆍ저소음포장 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제1항. 도로점용허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제63조제1항제2호. 도로점용허가의 취소 중 ‘1년 이내’. -/
abbrev bound63p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제66조제2항. 점용료의 징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조. 점용료 징수의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem68 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제71조제1항. 점용료 부과처분에 대한 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound71p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제71조제2항. 점용료 부과처분에 대한 이의신청 특례 중 ‘21일 이내’. -/
abbrev bound71p2 (days : Nat) : Prop :=
  days ≤ 21

/-- 제71조제2항. 점용료 부과처분에 대한 이의신청 특례 중 ‘21일 이내’. -/
abbrev bound71p2n2 (days : Nat) : Prop :=
  days ≤ 21

/-- 제74조제1항. 행정대집행의 적용 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조제1항. 통행의 금지ㆍ제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조제4항. 통행의 금지ㆍ제한 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation76p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제80조. 차량의 회차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem80 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제96조. 법령 위반자 등에 대한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem96 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조제1항. 공익을 위한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제98조제1항. 도로관리청에 대한 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제100조제1항. 이행강제금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount100p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제101조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem101 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제103조제1항. 수수료의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem103p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제106조제3항. 권리ㆍ의무의 승계 등 중 ‘15일 이내’. -/
abbrev bound106p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제109조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem109 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제113조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem113p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제113조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound113p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제113조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount113p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제113조제3항. 벌칙 중 ‘3년 이상’. -/
abbrev bound113p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제113조제4항. 벌칙 중 ‘3년 이상’. -/
abbrev bound113p4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제113조제4항. 벌칙 중 ‘5년 이상’. -/
abbrev bound113p4n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제113조제5항. 벌칙 중 ‘3년 이하’. -/
abbrev bound113p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제113조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount113p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제113조제5항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount113p5n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제113조제6항. 벌칙 중 ‘3년 이하’. -/
abbrev bound113p6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제113조제6항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount113p6 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제114조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem114 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제114조. 벌칙 중 ‘2년 이하’. -/
abbrev bound114 (years : Nat) : Prop :=
  years ≤ 2

/-- 제114조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount114 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제115조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem115 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제115조. 벌칙 중 ‘1년 이하’. -/
abbrev bound115 (years : Nat) : Prop :=
  years ≤ 1

/-- 제115조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount115 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제116조. 양벌규정 중 ‘5천만원 이하’(원 단위). -/
abbrev amount116 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제117조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제117조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount117p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제117조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제117조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount117p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제117조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제117조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount117p3 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제117조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.Roads
