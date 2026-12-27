import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 혁신도시 조성 및 발전에 관한 특별법 -/

namespace KoreanLaw.InnovationCities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .innovationCities :=
  ⟨"공공기관", "제2조제1호", "“공공기관”이라 함은 「지방자치분권 및 균형성장에 관한 특별법」 제2조제14호의 기관을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«이전공공기관» : LegalTerm .innovationCities :=
  ⟨"이전공공기관", "제2조제2호", "“이전공공기관”이라 함은 수도권에서 수도권이 아닌 지역으로 이전하는 공공기관(제29조제1항 단서의 규정에 따라 개별이전하는 공공기관을 포함한다)으로서 대통령령으로 정하는 기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«혁신도시» : LegalTerm .innovationCities :=
  ⟨"혁신도시", "제2조제3호", "“혁신도시”라 함은 이전공공기관을 수용하여 기업ㆍ대학ㆍ연구소ㆍ공공기관 등의 기관이 서로 긴밀하게 협력할 수 있는 혁신여건과 수준 높은 주거ㆍ교육ㆍ문화 등의 정주(定住)환경을 갖추도록 이 법에 따라 개발하는 미래형도시를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«혁신도시개발예정지구» : LegalTerm .innovationCities :=
  ⟨"혁신도시개발예정지구", "제2조제4호", "“혁신도시개발예정지구”라 함은 혁신도시개발사업을 시행하기 위하여 제7조의 규정에 따라 지정ㆍ고시된 지구를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«혁신도시개발사업» : LegalTerm .innovationCities :=
  ⟨"혁신도시개발사업", "제2조제5호", "“혁신도시개발사업”이라 함은 혁신도시를 조성하기 위하여 시행하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«종전부동산» : LegalTerm .innovationCities :=
  ⟨"종전부동산", "제2조제6호", "“종전부동산”이라 함은 수도권에 있는 이전공공기관의 청사 등의 건축물과 그 부지를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«기반시설» : LegalTerm .innovationCities :=
  ⟨"기반시설", "제2조제7호", "“기반시설”이라 함은 「국토의 계획 및 이용에 관한 법률」 제2조제6호의 기반시설을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«공공시설» : LegalTerm .innovationCities :=
  ⟨"공공시설", "제2조제8호", "“공공시설”이라 함은 「국토의 계획 및 이용에 관한 법률」 제2조제13호의 공공시설을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«수도권» : LegalTerm .innovationCities :=
  ⟨"수도권", "제2조제9호", "“수도권”이라 함은 「수도권정비계획법」 제2조제1호의 지역을 말한다."⟩

/-- 제29조의4제1항. 설치 선언. -/
def «설치».«지역인재채용협의체» : Institution .innovationCities :=
  ⟨"지역인재채용협의체", "제29조의4제1항", .required, "이전공공기관이 이전하는 지역을 관할하는 시ㆍ도지사는 이전지역인재의 취업을 촉진하기 위하여 시ㆍ도에 협의체(이하 “지역인재채용협의체”라 한다)를 둔다."⟩

/-- 제31조제1항. 설치 선언. -/
def «설치».«혁신도시발전위원회» : Institution .innovationCities :=
  ⟨"혁신도시발전위원회", "제31조제1항", .required, "혁신도시를 효율적으로 관리하고 지역발전과 혁신여건 조성을 지원하기 위하여 시ㆍ도에 혁신도시발전위원회를 둔다. 이 경우 둘 이상의 시ㆍ도가 공동으로 1개의 혁신도시(이하 “공동혁신도시”라 한다)를 건설하는 경우에는 공동으로 혁신도시발전위원회를 둔다."⟩

/-- 제47조의3제1항. 설치 선언. -/
def «설치».«혁신도시 발전지원센터» : Institution .innovationCities :=
  ⟨"혁신도시 발전지원센터", "제47조의3제1항", .optional, "시ㆍ도지사는 혁신도시 내 기업, 대학, 연구소 등(이하 이 조에서 “기업등”이라 한다)을 유치ㆍ지원하고 혁신도시를 지역성장 거점으로 육성하기 위하여 혁신도시 발전지원센터(이하 “발전지원센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조제3항. 관계 행정기관의 장이 협의요청을 받은 날부터 필요한 조치를 할 기한. -/
abbrev consultation (requested acted : Prop) (days : Nat) : Prop :=
  requested → acted ∧ days ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조의2제1항. 혁신도시 종합발전계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조의2제2항. 혁신도시 종합발전계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제5조의2제3항. 혁신도시 종합발전계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제5조의2제3항. 혁신도시 종합발전계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5s2p3 (years : Nat) : Prop :=
  years = 5

/-- 제5조의5. 경매 등에 따른 건축물등의 취득 중 ‘6개월 이내’. -/
abbrev bound5s5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조의6제1항. 입주승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조의6제1항. 입주승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound5s6p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조의6제1항제1호. 입주승인의 취소 등 중 ‘1년 이내’. -/
abbrev bound5s6p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제5조의6제1항제3호. 입주승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound5s6p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조의6제1항제3호. 입주승인의 취소 등 중 ‘6개월 이상’. -/
abbrev bound5s6p1i3n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제5조의6제2항제2호. 입주승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound5s6p2i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조의7제1항. 건축물등의 양도명령 중 ‘6개월 이상’. -/
abbrev bound5s7p1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제5조의8. 건축 허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 혁신도시개발예정지구의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항제1호. 혁신도시개발예정지구의 지정 해제 중 ‘2년 이내’. -/
abbrev bound8p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제8조제1항제2호. 혁신도시개발예정지구의 지정 해제 중 ‘3년 이내’. -/
abbrev bound8p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제9조제2항. 행위 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 개발계획의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems11p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제14조제4항. 관련 인ㆍ허가 등의 의제 중 ‘20일 이내’. -/
abbrev bound14p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제23조제3항. 국ㆍ공유지의 처분제한 등 중 ‘30일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제3항. 광역교통개선대책의 수립에 관한 특례 중 ‘30일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조의2제5항. 이전공공기관등의 지역인재 채용 등 중 ‘매년’의 주기. -/
abbrev annual29s2p5 (years : Nat) : Prop :=
  years = 1

/-- 제29조의3제1항. 이전공공기관의 지역발전에 대한 기여 중 ‘매년’의 주기. -/
abbrev annual29s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제29조의3제2항. 이전공공기관의 지역발전에 대한 기여 중 각 호의 결합(모두). -/
abbrev allItems29s3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제29조의3제3항. 이전공공기관의 지역발전에 대한 기여 중 ‘매년’의 주기. -/
abbrev annual29s3p3 (years : Nat) : Prop :=
  years = 1

/-- 제29조의4제3항. 지역인재채용협의체 중 ‘10명 이상 25명 이하’. -/
abbrev bound29s4p3 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 25

/-- 제29조의5제2항. 이전공공기관의 우선 구매 중 ‘매년’의 주기. -/
abbrev annual29s5p2 (years : Nat) : Prop :=
  years = 1

/-- 제31조제3항. 혁신도시발전위원회 중 ‘20인 이내’. -/
abbrev bound31p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제31조제3항. 혁신도시발전위원회 중 ‘30명 이내’. -/
abbrev bound31p3n2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제43조제2항. 종전부동산의 처리계획 수립 등 중 ‘3개월 이내’. -/
abbrev bound43p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조제3항. 종전부동산의 처리계획 수립 등 중 ‘2인 이상’. -/
abbrev bound43p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제55조제1항. 법률 등의 위반자에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조의2제1항. 이행강제금 중 ‘6개월 이내’. -/
abbrev bound55s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제55조의2제4항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual55s2p4 (years : Nat) : Prop :=
  years = 1

/-- 제57조제2항. 권한의 위임ㆍ위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제58조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제58조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound58p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount58p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제59조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare59 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제60조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제60조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.InnovationCities
