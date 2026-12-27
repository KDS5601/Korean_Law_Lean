import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도시공원 및 녹지 등에 관한 법률 -/

namespace KoreanLaw.CityParks

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공원녹지» : LegalTerm .cityParks :=
  ⟨"공원녹지", "제2조제1호", "“공원녹지”란 쾌적한 도시환경을 조성하고 시민의 휴식과 정서 함양에 이바지하는 다음 각 목의 공간 또는 시설을 말한다.\n가. 도시공원, 녹지, 유원지, 공공공지(公共空地) 및 저수지\n나. 나무, 잔디, 꽃, 지피식물(地被植物) 등의 식생(이하 “식생”이라 한다)이 자라는 공간\n다. 그 밖에 국토교통부령으로 정하는 공간 또는 시설"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도시녹화» : LegalTerm .cityParks :=
  ⟨"도시녹화", "제2조제2호", "“도시녹화”란 식생, 물, 토양 등 자연친화적인 환경이 부족한 도시지역(「국토의 계획 및 이용에 관한 법률」 제6조제1호에 따른 도시지역을 말하며, 같은 조 제2호에 따른 관리지역에 지정된 지구단위계획구역을 포함한다. 이하 같다)의 공간(「산림자원의 조성 및 관리에 관한 법률」 제2조제1호에 따른 산림은 제외한다)에 식생을 조성하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«도시공원» : LegalTerm .cityParks :=
  ⟨"도시공원", "제2조제3호", "“도시공원”이란 도시지역에서 도시자연경관을 보호하고 시민의 건강ㆍ휴양 및 정서생활을 향상시키는 데에 이바지하기 위하여 설치 또는 지정된 다음 각 목의 것을 말한다. 다만, 제3조, 제14조, 제15조, 제16조, 제16조의2, 제17조, 제19조, 제19조의2, 제19조의3, 제20조, 제21조, 제21조의2, 제22조부터 제25조까지, 제39조, 제40조, 제42조, 제46조, 제48조의2, 제52조 및 제52조의2에서는 나목에 따른 도시자연공원구역은 제외한다.\n가. 「국토의 계획 및 이용에 관한 법률」 제2조제6호나목에 따른 공원으로서 같은 법 제30조에 따라 도시ㆍ군관리계획으로 결정된 공원\n나. 「국토의 계획 및 이용에 관한 법률」 제38조의2에 따라 도시ㆍ군관리계획으로 결정된 도시자연공원구역(이하 “도시자연공원구역”이라 한다)"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공원시설» : LegalTerm .cityParks :=
  ⟨"공원시설", "제2조제4호", "“공원시설”이란 도시공원의 효용을 다하기 위하여 설치하는 다음 각 목의 시설을 말한다.\n가. 도로 또는 광장\n나. 화단, 분수, 조각 등 조경시설\n다. 휴게소, 긴 의자 등 휴양시설\n라. 그네, 미끄럼틀 등 유희시설\n마. 테니스장, 수영장, 궁도장 등 운동시설\n바. 식물원, 동물원, 수족관, 박물관, 야외음악당 등 교양시설\n사. 주차장, 매점, 화장실 등 이용자를 위한 편익시설\n아. 관리사무소, 출입문, 울타리, 담장 등 공원관리시설\n자. 실습장, 체험장, 학습장, 농자재 보관창고 등 도시농업(「도시농업의 육성 및 지원에 관한 법률」 제2조제1호에 따른 도시농업을 말한다. 이하 같다)을 위한 시설\n차. 내진성 저수조, 발전시설, 소화 및 급수시설, 비상용 화장실 등 재난관리시설\n카. 그 밖에 도시공원의 효용을 다하기 위한 시설로서 국토교통부령으로 정하는 시설"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«녹지» : LegalTerm .cityParks :=
  ⟨"녹지", "제2조제5호", "“녹지”란 「국토의 계획 및 이용에 관한 법률」 제2조제6호나목에 따른 녹지로서 도시지역에서 자연환경을 보전하거나 개선하고, 공해나 재해를 방지함으로써 도시경관의 향상을 도모하기 위하여 같은 법 제30조에 따른 도시ㆍ군관리계획으로 결정된 것을 말한다."⟩

/-- 제49조의2제1항. 설치 선언. -/
def «설치».«중앙도시공원위원회» : Institution .cityParks :=
  ⟨"중앙도시공원위원회", "제49조의2제1항", .required, "공원녹지의 확충ㆍ관리ㆍ이용 및 도시녹화를 위한 중요사항을 심의하기 위하여 국토교통부장관 소속으로 중앙도시공원위원회를 둔다."⟩

/-- 제50조제1항. 설치 선언. -/
def «설치».«시ㆍ도도시공원위원회» : Institution .cityParks :=
  ⟨"시ㆍ도도시공원위원회", "제50조제1항", .optional, "공원녹지와 관련된 다음 각 호의 기능을 수행하기 위하여 시ㆍ도에 시ㆍ도도시공원위원회를 둘 수 있다.\n1. 공원녹지기본계획에 관한 자문에 대한 조언\n2. 공원조성계획의 심의\n3. 도시녹화계획의 심의\n4. 그 밖에 공원녹지와 관련하여 시ㆍ도지사가 회의에 부치는 사항의 심의"⟩

/-- 제50조제2항. 설치 선언. -/
def «설치».«시ㆍ군도시공원위원회» : Institution .cityParks :=
  ⟨"시ㆍ군도시공원위원회", "제50조제2항", .optional, "공원녹지기본계획에 대한 자문에 응하고 공원조성계획 및 공원녹지와 관련하여 시장ㆍ군수가 회의에 부치는 사항을 심의하기 위하여 시ㆍ군에 시ㆍ군도시공원위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제3항. 제1항·제2항 협의 요청에 대한 관계 행정기관장의 의견 제시 기한. -/
abbrev opinion (requested specialReason sentToGovernor : Prop) (daysFromReceipt : Nat) : Prop :=
  requested ∧ ¬specialReason → sentToGovernor ∧ daysFromReceipt ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정책 수립을 위한 조사ㆍ평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제4조의2제1항. 국가공원녹지기본계획 등의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의2제2항. 국가공원녹지기본계획 등의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems4s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제3항. 공원녹지기본계획의 수립권자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제1항. 공원녹지기본계획의 내용 등 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제2항. 공원녹지기본계획의 수립을 위한 기초조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 공청회 및 지방의회의 의견청취 등 중 ‘30일 이내’. -/
abbrev bound8p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제3항. 공원녹지기본계획의 수립 등 중 ‘30일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제2항. 공원녹지기본계획의 효력 및 정비 중 ‘5년마다’. -/
abbrev cycle10p2 (years : Nat) : Prop :=
  years = 5

/-- 제10조의2제2항. 공원녹지정보체계 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 녹화계약 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제2항. 자연적 녹지의 보전을 위한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의2제2항. 공원조성계획의 결정 중 ‘14일 이상’. -/
abbrev bound16s2p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제17조제3항. 도시공원 결정의 실효 중 ‘10년 이내’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제19조제5항. 도시공원의 설치 및 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제4항. 민간공원추진자의 도시공원 및 공원시설의 설치ㆍ관리 중 ‘5분의 4 이상’. -/
abbrev ratio21p4 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제21조의2제1항. 도시공원 부지에서의 개발행위 등에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems21s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제24조제1항. 도시공원의 점용허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제2항. 도시공원의 점용허가 중 각 호의 결합(모두). -/
abbrev allItems24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제25조제2항. 원상회복 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제1항. 국가도시공원의 지정ㆍ예산지원 등에 관한 특례 중 ‘5년 이내’. -/
abbrev bound25s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조제1항. 토지매수의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 매수 청구의 절차 등 중 ‘1년 이내’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조제1항. 녹지의 점용허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조. 법령 등의 위반자에 대한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 법령 등의 위반자에 대한 처분 중 ‘3개월 이내’. -/
abbrev bound45 (months : Nat) : Prop :=
  months ≤ 3

/-- 제46조제1항. 공익을 위한 감독처분 및 손실보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제1항. 도시공원 등에서의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제49조제2항. 도시공원 등에서의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제3항. 도시공원위원회 중 ‘10명 이상’. -/
abbrev bound50p3 (people : Nat) : Prop :=
  people ≥ 10

/-- 제53조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조. 벌칙 중 ‘1년 이하’. -/
abbrev bound53 (years : Nat) : Prop :=
  years ≤ 1

/-- 제53조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제55조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare55 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제56조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제56조제2항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount56p2 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.CityParks
