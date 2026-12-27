import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수목원ㆍ정원의 조성 및 진흥에 관한 법률 -/

namespace KoreanLaw.Arboreta

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수목원» : LegalTerm .arboreta :=
  ⟨"수목원", "제2조제1호", "“수목원”이란 수목을 중심으로 수목유전자원을 수집ㆍ증식ㆍ보존ㆍ관리 및 전시하고 수목유전자원에 관한 교육을 실시하며, 그 자원화를 위한 학술적ㆍ산업적 연구 등을 하는 시설로서 농림축산식품부령으로 정하는 기준에 따라 다음 각 목의 시설을 갖춘 것을 말한다.\n가. 수목유전자원의 증식 및 재배 시설\n나. 수목유전자원의 관리시설\n다. 화목원ㆍ자생식물원 등 농림축산식품부령으로 정하는 수목유전자원 전시시설\n라. 그 밖에 수목원의 관리ㆍ운영에 필요한 시설"⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«정원» : LegalTerm .arboreta :=
  ⟨"정원", "제2조제1호의2", "“정원”이란 식물, 토석, 시설물(조형물을 포함한다) 등을 전시ㆍ배치하거나 재배ㆍ가꾸기 등을 통하여 지속적인 관리가 이루어지는 공간(시설과 그 토지를 포함한다)을 말한다. 다만, 「문화유산의 보존 및 활용에 관한 법률」 제2조에 따른 문화유산, 「자연유산의 보존 및 활용에 관한 법률」에 따른 자연유산, 「자연공원법」에 따른 자연공원, 「도시공원 및 녹지 등에 관한 법률」에 따른 도시공원 등 대통령령으로 정하는 공간은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수목유전자원» : LegalTerm .arboreta :=
  ⟨"수목유전자원", "제2조제2호", "“수목유전자원”이란 수목 등 산림식물(자생ㆍ재배 식물을 포함한다)과 그 식물의 종자ㆍ조직ㆍ세포ㆍ화분(花粉)ㆍ포자(胞子) 및 이들의 유전자 등으로서 학술적ㆍ산업적 가치가 있는 유전자원을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수목원 또는 정원 전문가» : LegalTerm .arboreta :=
  ⟨"수목원 또는 정원 전문가", "제2조제3호", "“수목원 또는 정원 전문가”란 수목유전자원 또는 식물에 대한 지식을 체계적으로 전달하고 수목원 또는 정원을 효과적으로 조성ㆍ관리 및 보전ㆍ전시하기 위하여 제18조의16제1항에 따라 지정된 수목원 또는 정원 전문가 교육기관에서 수목원 또는 정원 전문가 교육과정을 이수한 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«희귀식물» : LegalTerm .arboreta :=
  ⟨"희귀식물", "제2조제4호", "“희귀식물”이란 자생식물 중 개체수와 자생지가 감소되고 있어 특별한 보호ㆍ관리가 필요한 식물로서 농림축산식품부령으로 정하는 식물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«특산식물» : LegalTerm .arboreta :=
  ⟨"특산식물", "제2조제5호", "“특산식물”이란 자생식물 중 우리나라에만 분포하고 있는 식물로서 농림축산식품부령으로 정하는 식물을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«정원산업» : LegalTerm .arboreta :=
  ⟨"정원산업", "제2조제6호", "“정원산업”이란 정원용 식물, 시설물 및 재료를 생산ㆍ유통하거나 이에 필요한 서비스 등을 제공하는 산업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«정원치유» : LegalTerm .arboreta :=
  ⟨"정원치유", "제2조제7호", "“정원치유”란 정원의 다양한 기능과 자원을 활용하여 신체적, 정신적 건강을 회복하고 유지ㆍ증진시키는 활동을 말한다."⟩

/-- 제18조의15제1항. 설치 선언. -/
def «설치».«정원지원센터» : Institution .arboreta :=
  ⟨"정원지원센터", "제18조의15제1항", .optional, "산림청장은 정원산업 진흥에 필요한 업무를 지원하기 위하여 정원지원센터(이하 “지원센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

/-- 제18조의19제1항. 설치 선언. -/
def «설치».«한국수목원정원관리원» : Institution .arboreta :=
  ⟨"한국수목원정원관리원", "제18조의19제1항", .required, "다음 각 호의 사업을 효율적으로 추진하기 위하여 한국수목원정원관리원(이하 “관리원”이라 한다)을 설립한다.\n1. 제5조제3항에 따른 기후 및 식생대별 국립수목원의 운영 및 관리 업무\n1의2. 정원산업 진흥 및 정원문화 활성화에 관한 사업\n2. 다른 법령에서 관리원이 수행할 수 있도록 한 사업\n3. 수목원 및 정원 진흥 등을 위하여 국가, 지방자치단체 또는 그 밖의 기관으로부터 위탁받은 사업\n4. 그 밖에 관리원의 목적 달성을 위하여 필요한 사업으로서 대통령령으로 정하는 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 수목원ㆍ정원진흥기본계획 등의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제18조의19제3항. 관리원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제18조의19제5항. 관리원 이외의 자가 한국수목원정원관리원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 수목원ㆍ정원진흥기본계획 등의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 수목원ㆍ정원진흥기본계획 등의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제6항. 수목원ㆍ정원진흥기본계획 등의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조의2제3항. 수목원조성예정지의 지정ㆍ해제 등 중 ‘3년 이내’. -/
abbrev bound6s2p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제6조의2제4항. 수목원조성예정지의 지정ㆍ해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제5항. 수목원조성계획의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제5항제1호. 수목원조성계획의 승인 등 중 ‘1년 이내’. -/
abbrev bound7p5i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제5항제1호. 수목원조성계획의 승인 등 중 ‘1년 이상’. -/
abbrev bound7p5i1n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제7조제8항. 수목원조성계획의 승인 등 중 ‘20일 이내’. -/
abbrev bound7p8 (days : Nat) : Prop :=
  days ≤ 20

/-- 제7조제9항. 수목원조성계획의 승인 등 중 ‘10일 이내’. -/
abbrev bound7p9 (days : Nat) : Prop :=
  days ≤ 10

/-- 제12조제2항. 개원 및 휴원 중 ‘6개월 이상’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제13조제1항. 등록의 말소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제1항. 조사ㆍ수집 중 ‘5년마다’. -/
abbrev cycle13s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제13조의3제3항. 국가희귀ㆍ특산식물보전기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s3p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조의3제3항. 국가희귀ㆍ특산식물보전기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound13s3p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조의3제3항제3호. 국가희귀ㆍ특산식물보전기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound13s3p3i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제17조제1항. 시정요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 시정요구 중 ‘6개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조의2. 수목원에서의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 등록의 취소 중 ‘6개월 이내’. -/
abbrev bound18p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제3항. 등록의 취소 중 ‘7일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제4항. 등록의 취소 중 ‘2년 이내’. -/
abbrev bound18p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조의8. 정원에서의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의10제2항. 실태조사 및 통계 작성 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의17제1항. 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound18s17p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조의17제2항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조의17제2항제3호. 지정의 취소 등 중 ‘3년 이상’. -/
abbrev bound18s17p2i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제18조의20제1항. 임원 중 ‘13명 이내’. -/
abbrev bound18s20p1 (people : Nat) : Prop :=
  people ≤ 13

/-- 제18조의20제1항. 임원 중 ‘5명 이내’. -/
abbrev bound18s20p1n2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제21조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item1s2 item1s3 item2 item2s2 item2s3 item2s4 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3

/-- 제23조의3. 벌칙 중 ‘3년 이하’. -/
abbrev bound23s3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조의3. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23s3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제24조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제24조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제2항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.Arboreta
