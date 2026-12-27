import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도심 복합개발 지원에 관한 법률 -/

namespace KoreanLaw.UrbanComplexes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도심복합개발혁신지구» : LegalTerm .urbanComplexes :=
  ⟨"도심복합개발혁신지구", "제2조제1호", "“도심복합개발혁신지구”란 도시의 성장 거점을 조성하거나 주택을 신속하게 공급할 목적으로 역세권 노후지역, 준공업지역 등 대통령령으로 정하는 지역에서 복합개발사업을 시행하기 위하여 제9조에 따라 지정ㆍ고시되는 지구를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«복합개발계획» : LegalTerm .urbanComplexes :=
  ⟨"복합개발계획", "제2조제2호", "“복합개발계획”이란 도심복합개발혁신지구에서 복합개발사업을 체계적이고 계획적으로 추진하기 위한 복합적 토지이용 및 건축물의 주용도ㆍ건폐율ㆍ용적률 등에 관한 계획을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«복합개발사업» : LegalTerm .urbanComplexes :=
  ⟨"복합개발사업", "제2조제3호", "“복합개발사업”이란 도심복합개발혁신지구에서 복합개발계획을 수립하여 시행하는 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 성장거점형 복합개발사업: 도심 또는 생활권의 중심지역이나 대중교통 결절지 등 지역거점으로 육성할 필요가 있는 지역에 기술과 산업의 융복합을 통하여 문화시설, 산업시설, 업무시설, 판매시설, 주택 등을 복합하여 건설하는 사업\n나. 주거중심형 복합개발사업: 도심 내 역세권, 준공업지역 등 해당 지방자치단체의 조례로 정하는 지역에서 대통령령으로 정하는 비율 이상의 주택을 업무시설, 판매시설, 산업시설 등과 복합하여 건설하는 사업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사업시행자» : LegalTerm .urbanComplexes :=
  ⟨"사업시행자", "제2조제4호", "“사업시행자”란 복합개발사업의 시행을 위하여 제14조에 따라 시ㆍ도지사등이 지정하는 자를 말한다."⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«도심복합개발통합심의위원회» : Institution .urbanComplexes :=
  ⟨"도심복합개발통합심의위원회", "제21조제1항", .required, "시ㆍ도지사등은 복합개발사업 시행계획의 인가와 관련하여 다음 각 호의 사항을 통합하여 검토 및 심의(이하 “통합심의”라 한다)하기 위하여 각 특별시, 통합특별시, 광역시, 특별자치시, 도, 특별자치도 및 대도시(이하 이 조에서 “시ㆍ도등”이라 한다)에 도심복합개발통합심의위원회를 둔다.\n1. 「건축법」에 따른 건축물의 건축 및 특별건축구역의 지정 등에 관한 사항\n2. 「경관법」에 따른 경관 심의에 관한 사항\n3. 「교육환경 보호에 관한 법률」에 따른 교육환경평가\n4. 「국토의 계획 및 이용에 관한 법률」에 따른 도시ㆍ군관리계획 및 개발행위에 관한 사항\n5. 「도시교통정비 촉진법」에 따른 교통영향평가에 관한 사항\n6. 「자연재해대책법」에 따른 재해영향평가 등에 관한 사항\n7. 그 밖에 국토교통부장관, 시ㆍ도지사등 또는 시장ㆍ군수등이 필요하다고 인정하여 통합심의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제47조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
통합심의위원회의 위원 중 공무원이 아닌 위원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제49조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제48조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 도심복합개발혁신지구의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항. 복합개발계획 입안 제안 중 ‘4분의 1 이상’. -/
abbrev ratio6p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제6조제1항. 복합개발계획 입안 제안 중 ‘2분의 1 이상’. -/
abbrev ratio6p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제6조제2항. 복합개발계획 입안 제안 중 ‘14일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제6조제3항. 복합개발계획 입안 제안 중 ‘60일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제6조제5항. 복합개발계획 입안 제안 중 ‘100분의 30 이상’. -/
abbrev ratio6p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제7조제1항. 복합개발계획의 입안을 위한 주민의견청취 등 중 ‘30일 이상’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제7조제2항. 복합개발계획의 입안을 위한 주민의견청취 등 중 ‘60일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제8조제2항. 도심복합개발혁신지구 등의 지정 신청 등 중 ‘3분의 2 이상’. -/
abbrev ratio8p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제8조제2항. 도심복합개발혁신지구 등의 지정 신청 등 중 ‘2분의 1 이상’. -/
abbrev ratio8p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제9조제4항. 도심복합개발혁신지구 등의 지정ㆍ고시 등 중 ‘14일 이상’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제10조제1항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제10조제2항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 도심복합개발혁신지구 등의 지정해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항제1호. 도심복합개발혁신지구 등의 지정해제 등 중 ‘100분의 30 이상’. -/
abbrev ratio11p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제11조제3항. 도심복합개발혁신지구 등의 지정해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항제1호. 도심복합개발혁신지구 등의 지정해제 등 중 ‘2분의 1 이상’. -/
abbrev ratio11p3i1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제11조제3항제1호. 도심복합개발혁신지구 등의 지정해제 등 중 ‘3분의 2 이하’. -/
abbrev ratio11p3i1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 2 * base

/-- 제11조제4항. 도심복합개발혁신지구 등의 지정해제 등 중 ‘14일 이상’. -/
abbrev bound11p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제13조. 복합개발사업의 시행방식 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항제4호. 복합개발사업의 시행자 중 ‘20명 이내’. -/
abbrev bound14p1i4 (people : Nat) : Prop :=
  people ≤ 20

/-- 제15조제1항. 토지등소유자의 지위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항제2호. 토지등소유자의 지위 등 중 ‘19세 미만’. -/
abbrev bound15p1i2 (age : Nat) : Prop :=
  age < 19

/-- 제15조제1항제2호. 토지등소유자의 지위 등 중 ‘19세 이상’. -/
abbrev bound15p1i2n2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제15조제2항제1호. 토지등소유자의 지위 등 중 ‘1년 이상’. -/
abbrev bound15p2i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제15조제2항제3호. 토지등소유자의 지위 등 중 ‘2년 이상’. -/
abbrev bound15p2i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제16조제2항. 토지등소유자 전체회의 중 ‘5분의 1 이상’. -/
abbrev ratio16p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제16조제3항. 토지등소유자 전체회의 중 ‘3분의 2 이상’. -/
abbrev ratio16p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제16조제3항. 토지등소유자 전체회의 중 ‘2분의 1 이상’. -/
abbrev ratio16p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제17조제1항. 시공자의 선정 등 중 ‘2회 이상’. -/
abbrev bound17p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제18조제2항. 복합개발사업 시행계획의 인가 중 ‘20일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제18조제7항. 복합개발사업 시행계획의 인가 중 ‘14일 이상’. -/
abbrev bound18p7 (days : Nat) : Prop :=
  days ≥ 14

/-- 제21조제2항. 도심복합개발통합심의위원회의 설치 등 중 ‘33명 이하’. -/
abbrev bound21p2 (people : Nat) : Prop :=
  people ≤ 33

/-- 제21조제3항제4호. 도심복합개발통합심의위원회의 설치 등 중 ‘1명 이상’. -/
abbrev bound21p3i4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제21조제4항. 도심복합개발통합심의위원회의 설치 등 중 ‘7일 이내’. -/
abbrev bound21p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제21조제5항. 도심복합개발통합심의위원회의 설치 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes21p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제24조제1항. 매도청구 중 ‘30일 이내’. -/
abbrev bound24p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제2항. 매도청구 중 ‘2개월 이내’. -/
abbrev bound24p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제24조제4항. 매도청구 중 ‘2개월 이내’. -/
abbrev bound24p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제24조제5항. 매도청구 중 ‘90일 이내’. -/
abbrev bound24p5 (days : Nat) : Prop :=
  days ≤ 90

/-- 제24조제6항. 매도청구 중 ‘60일 이내’. -/
abbrev bound24p6 (days : Nat) : Prop :=
  days ≤ 60

/-- 제24조제7항. 매도청구 중 ‘100분의 15 이하’. -/
abbrev ratio24p7 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 15 * base

/-- 제26조제2항제1호. 관리처분계획의 인가 중 ‘2인 이상’. -/
abbrev bound26p2i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제27조제6호. 관리처분계획의 수립 기준 등 중 ‘2명 이상’. -/
abbrev bound27i6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제28조제1항. 권리산정기준일 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 분양신청 및 관리처분계획의 인가절차 등 중 ‘120일 이내’. -/
abbrev bound29p1 (days : Nat) : Prop :=
  days ≤ 120

/-- 제29조제2항. 분양신청 및 관리처분계획의 인가절차 등 중 ‘30일 이상 60일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≥ 30 ∧ days ≤ 60

/-- 제29조제4항. 분양신청 및 관리처분계획의 인가절차 등 중 ‘30일 이상’. -/
abbrev bound29p4 (days : Nat) : Prop :=
  days ≥ 30

/-- 제29조제5항. 분양신청 및 관리처분계획의 인가절차 등 중 ‘30일 이내’. -/
abbrev bound29p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제31조제3항. 건축물 등의 사용ㆍ수익의 중지 및 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제4항. 건축물 등의 사용ㆍ수익의 중지 및 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제2항. 공공기여 중 ‘100분의 50 이하’. -/
abbrev ratio38p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제38조제4항. 공공기여 중 ‘100분의 50 이상’. -/
abbrev ratio38p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제40조제1항. 복합개발사업 지원기구 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제1항. 이주대책 마련 중 ‘3개월 이상’. -/
abbrev bound43p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제48조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound48p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount48p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제48조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제48조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound48p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제48조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound48p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제48조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount48p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제48조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound48p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare49 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제50조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.UrbanComplexes
