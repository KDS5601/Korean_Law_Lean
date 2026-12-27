import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항만 재개발 및 주변지역 발전에 관한 법률 -/

namespace KoreanLaw.PortRedevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«항만» : LegalTerm .portRedevelopment :=
  ⟨"항만", "제2조제1호", "“항만”이란 「항만법」 제2조제1호에 따른 항만을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«항만구역» : LegalTerm .portRedevelopment :=
  ⟨"항만구역", "제2조제2호", "“항만구역”이란 「항만법」 제2조제4호에 따른 항만구역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«주변지역» : LegalTerm .portRedevelopment :=
  ⟨"주변지역", "제2조제3호", "“주변지역”이란 항만구역과 인접한 지역으로서 항만구역과의 조화로운 개발을 위하여 항만재개발사업에 포함시킬 필요성이 있는 지역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«항만재개발사업» : LegalTerm .portRedevelopment :=
  ⟨"항만재개발사업", "제2조제4호", "“항만재개발사업”이란 도시와 항만의 조화로운 발전, 항만의 기능회복과 이용활성화 및 공공복리 증진을 목적으로 노후하거나 유휴 상태에 있는 항만구역 및 그 주변지역을 정비하거나 개발하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업구역» : LegalTerm .portRedevelopment :=
  ⟨"사업구역", "제2조제5호", "“사업구역”이란 항만재개발사업을 계획적이고 체계적으로 시행하기 위하여 제12조에 따라 지정ㆍ고시한 구역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«복합시설용지» : LegalTerm .portRedevelopment :=
  ⟨"복합시설용지", "제2조제6호", "“복합시설용지”란 하나의 용지에 「항만법」 제2조제5호나목부터 마목까지의 항만시설[같은 호 나목6)의 시설은 제외한다] 또는 주거ㆍ교육ㆍ휴양ㆍ관광ㆍ문화ㆍ상업ㆍ체육 등과 관련된 시설의 일부 또는 전부를 설치하기 위한 용지를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«기반시설» : LegalTerm .portRedevelopment :=
  ⟨"기반시설", "제2조제7호", "“기반시설”이란 「국토의 계획 및 이용에 관한 법률」 제2조제6호에 따른 기반시설을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«공공시설» : LegalTerm .portRedevelopment :=
  ⟨"공공시설", "제2조제8호", "“공공시설”이란 「국토의 계획 및 이용에 관한 법률」 제2조제13호에 따른 공공시설을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«상부시설» : LegalTerm .portRedevelopment :=
  ⟨"상부시설", "제2조제9호", "“상부시설”이란 항만재개발사업으로 조성되는 토지 위에 설치되는 건축물과 공작물을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«관리청» : LegalTerm .portRedevelopment :=
  ⟨"관리청", "제2조제10호", "“관리청”이란 항만 재개발에 관한 행정업무를 수행하는 다음 각 목의 구분에 따른 행정관청을 말한다.\n가. 「항만법」 제3조제2항제1호 및 제3항제1호에 따른 국가관리무역항 및 국가관리연안항: 해양수산부장관\n나. 「항만법」 제3조제2항제2호 및 제3항제2호에 따른 지방관리무역항 및 지방관리연안항: 특별시장ㆍ광역시장ㆍ도지사 또는 특별자치도지사(이하 “시ㆍ도지사”라 한다)"⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«생계대책협의회» : Institution .portRedevelopment :=
  ⟨"생계대책협의회", "제34조제1항", .qualified, "항만재개발사업이 시행되는 해당 항만을 관할하는 해양수산부 소속기관의 장 또는 시ㆍ도지사는 항만재개발사업에 따른 항운노동조합 소속 조합원의 생계안정 등과 관련된 다음 각 호의 사항을 협의하기 위한 회의체(이하 “생계대책협의회”라 한다)를 구성ㆍ운영할 수 있다. 다만, 대통령령으로 정하는 규모 이상의 공익사업을 시행하는 경우에는 생계대책협의회를 구성ㆍ운영하여야 한다.\n1. 제33조제1항에 따른 생계지원금 지급을 위한 사전 의견수렴에 관한 사항\n2. 항운노동조합 소속 조합원의 작업장 이전에 관한 사항\n3. 그 밖에 항운노동조합 소속 조합원의 생계대책 마련을 위하여 생계대책협의회의 위원장이 필요하다고 인정하는 사항"⟩

/-- 제40조제1항. 설치 선언. -/
def «설치».«입주자협의회» : Institution .portRedevelopment :=
  ⟨"입주자협의회", "제40조제1항", .optional, "관리청이 제36조에 따라 공사완료의 공고를 한 경우 해당 사업구역의 입주자 및 입주예정자는 사업구역의 효율적인 관리를 위하여 입주자협의회를 구성할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제28조제6항. 원형지개발자의 제한기간 중 제3자 매각 금지와 대통령령상 용도·관리청 사전 승인 예외. -/
abbrev resale (state localGov restricted designatedUse approved soldToThirdParty : Prop) : Prop :=
  ¬state ∧ ¬localGov ∧ restricted ∧ ¬(designatedUse ∧ approved) → ¬soldToThirdParty

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 항만재개발기본계획의 수립 중 ‘10년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 10

/-- 제5조제2항. 항만재개발기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제2항. 기본계획의 고시 등 중 ‘14일 이상’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제6조제2항. 기본계획의 고시 등 중 ‘14일 이상’. -/
abbrev bound6p2n2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제7조제1항. 기본계획의 변경 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제3항. 항만재개발사업계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems9p3 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item8s2 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16

/-- 제9조제7항. 항만재개발사업계획의 수립 중 ‘14일 이상’. -/
abbrev bound9p7 (days : Nat) : Prop :=
  days ≥ 14

/-- 제12조제2항. 사업구역의 지정 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제12조제2항제2호. 사업구역의 지정 중 ‘100분의 50 이내’. -/
abbrev ratio12p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제12조제2항제2호. 사업구역의 지정 중 ‘100분의 100 이내’. -/
abbrev ratio12p2i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 100 * base

/-- 제12조제8항. 사업구역의 지정 중 ‘14일 이상’. -/
abbrev bound12p8 (days : Nat) : Prop :=
  days ≥ 14

/-- 제13조제1항. 사업구역의 지정해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제1항제1호. 사업구역의 지정해제 중 ‘2년 이내’. -/
abbrev bound13p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조제1항제2호. 사업구역의 지정해제 중 ‘2년 이내’. -/
abbrev bound13p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조제1항제3호. 사업구역의 지정해제 중 ‘1년 이내’. -/
abbrev bound13p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조제2항. 행위 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제2항. 항만재개발사업 시행자의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조제2항제2호. 항만재개발사업 시행자의 지정 중 ‘2년 이내’. -/
abbrev bound15p2i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제2항제3호. 항만재개발사업 시행자의 지정 중 ‘1년 이내’. -/
abbrev bound15p2i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제2항. 항만재개발사업실시계획의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems17p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제17조제4항. 항만재개발사업실시계획의 승인 등 중 ‘14일 이상’. -/
abbrev bound17p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제18조제1항. 실시계획 승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항. 인가ㆍ허가 등의 의제 중 ‘20일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제28조제1항. 원형지의 공급과 개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조제1항. 원형지의 공급과 개발 중 ‘3분의 1 이내’. -/
abbrev ratio28p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 1 * base

/-- 제28조제7항. 원형지의 공급과 개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제8항. 원형지의 공급과 개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제3항. 국공유지의 처분제한 등 중 ‘30일 이내’. -/
abbrev bound29p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제39조제1항. 개발이익의 재투자 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 벌칙 중 ‘3년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제46조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조. 벌칙 중 ‘2년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 2

/-- 제46조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조. 벌칙 중 ‘1년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare48 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제49조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제49조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.PortRedevelopment
