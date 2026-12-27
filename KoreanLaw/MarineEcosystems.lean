import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양생태계의 보전 및 관리에 관한 법률 -/

namespace KoreanLaw.MarineEcosystems

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양생태계» : LegalTerm .marineEcosystems :=
  ⟨"해양생태계", "제2조제1호", "“해양생태계”라 함은 일정한 해역의 생물공동체와 이를 둘러싼 무기적(無機的) 또는 유기적 환경이 결합된 물질계 또는 기능계를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해양생태계의 보전 및 관리» : LegalTerm .marineEcosystems :=
  ⟨"해양생태계의 보전 및 관리", "제2조제2호", "“해양생태계의 보전 및 관리”라 함은 해양생태계를 체계적으로 보존ㆍ보호 또는 복원하고 해양생물다양성을 보전하기 위하여 행하여지는 모든 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해양생물다양성» : LegalTerm .marineEcosystems :=
  ⟨"해양생물다양성", "제2조제3호", "“해양생물다양성”이라 함은 해양생태계 내의 생물종 및 생물체의 다양성을 말하며, 종내(種內)ㆍ종간(種間) 및 생물의 서식지와 생태계의 다양성을 포함한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해양생물자원» : LegalTerm .marineEcosystems :=
  ⟨"해양생물자원", "제2조제4호", "“해양생물자원”이라 함은 사람을 위하여 가치가 있거나 실제적 또는 잠재적 용도가 있는 유전자원(遺傳資源), 생물체, 생물체의 부분, 개체군 그 밖에 해양생태계의 생물적 구성요소를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해양생태축» : LegalTerm .marineEcosystems :=
  ⟨"해양생태축", "제2조제5호", "“해양생태축”이라 함은 해양생태계 및 해양생물다양성을 통합적으로 보전ㆍ관리하고 해양생태계의 구조와 기능의 연속성을 유지하기 위하여 중요한 지역 또는 해역을 연결하여 구성된 축을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«해양생태도» : LegalTerm .marineEcosystems :=
  ⟨"해양생태도", "제2조제6호", "“해양생태도”라 함은 해양생태계를 생태적ㆍ경관적 가치 등에 따라 등급화하여 제12조에 따라 작성된 지도를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«해양의 기초생산» : LegalTerm .marineEcosystems :=
  ⟨"해양의 기초생산", "제2조제7호", "“해양의 기초생산”이라 함은 해양에서의 광합성이나 화학합성을 통하여 유기물질을 만들어 내는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«해양생물» : LegalTerm .marineEcosystems :=
  ⟨"해양생물", "제2조제8호", "“해양생물”이라 함은 해양생태계에서 서식하거나 자생하는 생물을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«회유성해양동물» : LegalTerm .marineEcosystems :=
  ⟨"회유성해양동물", "제2조제9호", "“회유성(回游性)해양동물”이라 함은 산란ㆍ먹이활동ㆍ번식 등을 위하여 무리를 지어 이동하는 동물로서 해양수산부령으로 정하는 종을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«해양포유동물» : LegalTerm .marineEcosystems :=
  ⟨"해양포유동물", "제2조제10호", "“해양포유동물”이라 함은 해양에서 서식하는 포유동물로서 해양수산부령으로 정하는 종을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«해양보호생물» : LegalTerm .marineEcosystems :=
  ⟨"해양보호생물", "제2조제11호", "“해양보호생물”이라 함은 다음 각 목의 어느 하나에 해당하는 해양생물종으로서 해양수산부령으로 정하는 종을 말한다.\n가. 우리나라의 고유한 종\n나. 개체수가 현저하게 감소하고 있는 종\n다. 학술적ㆍ경제적 가치가 높은 종\n라. 국제적으로 보호가치가 높은 종"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«해양생태계교란생물» : LegalTerm .marineEcosystems :=
  ⟨"해양생태계교란생물", "제2조제12호", "“해양생태계교란생물”이라 함은 다음 각 목의 어느 하나에 해당하는 생물로서 해양수산부령으로 정하는 종을 말한다.\n가. 외국으로부터 인위적 또는 자연적으로 유입되어 해양생태계의 균형에 교란을 가져오거나 가져올 우려가 있는 해양생물\n나. 유전자의 변형을 통하여 생산된 유전자변형생물체 중 해양생태계의 균형에 교란을 가져오거나 가져올 우려가 있는 해양생물"⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«유해해양생물» : LegalTerm .marineEcosystems :=
  ⟨"유해해양생물", "제2조제13호", "“유해해양생물”이라 함은 사람의 생명이나 재산에 피해를 주는 해양생물로서 해양수산부령으로 정하는 종을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«해양보호구역» : LegalTerm .marineEcosystems :=
  ⟨"해양보호구역", "제2조제14호", "“해양보호구역”이라 함은 해양생물다양성이 풍부하여 생태적으로 중요하거나 해양경관 등 해양자산이 우수하여 특별히 보전할 가치가 큰 구역으로서 제25조에 따라 해양수산부장관이 지정하는 구역을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«해양자산» : LegalTerm .marineEcosystems :=
  ⟨"해양자산", "제2조제15호", "“해양자산”이라 함은 사람의 생활이나 경제활동에 이용될 수 있는 유형ㆍ무형의 가치를 가진 해양생태계의 생물자원과 해양경관, 해양광물, 해수(海水) 및 해양에너지 등 비생물적 자원의 총체를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«국가해양생태공원» : LegalTerm .marineEcosystems :=
  ⟨"국가해양생태공원", "제2조제16호", "“국가해양생태공원”이란 해양자산의 생태적ㆍ경관적ㆍ학술적ㆍ경제적 가치를 보전하고 지속가능한 이용ㆍ관리를 위하여 제43조의2에 따라 해양수산부장관이 지정하는 구역을 말한다. 다만, 「자연공원법」 제2조에 따른 국립공원ㆍ도립공원 및 군립공원은 제외한다."⟩

/-- 제43조의3제3항. 설치 선언. -/
def «설치».«국가해양생태공원협의회» : Institution .marineEcosystems :=
  ⟨"국가해양생태공원협의회", "제43조의3제3항", .optional, "해양수산부장관은 국가해양생태공원의 효율적인 관리ㆍ운영을 협의하기 위하여 관계 중앙행정기관의 장 및 해당 지방자치단체의 장과 국가해양생태공원협의회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조의3제1항. 해양생태축의 관리계획 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 해양생태계보전ㆍ관리기본계획의 수립 중 ‘10년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 10

/-- 제9조제1항. 해양생태계보전ㆍ관리기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle9p1n2 (years : Nat) : Prop :=
  years = 5

/-- 제9조제11항. 해양생태계보전ㆍ관리기본계획의 수립 중 ‘2년마다’. -/
abbrev cycle9p11 (years : Nat) : Prop :=
  years = 2

/-- 제9조의3제1항. 해양생태축의 관리계획 등 중 ‘5년마다’. -/
abbrev cycle9s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제12조제4항. 해양생태도의 작성 중 ‘14일 이상’. -/
abbrev bound12p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제17조제3항. 서식지외보전기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제3항. 서식지외보전기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound17p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제4항. 해양동물의 구조ㆍ치료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조제4항. 해양동물의 구조ㆍ치료 중 ‘6개월 이내’. -/
abbrev bound18p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제4항제2호. 해양동물의 구조ㆍ치료 중 ‘3회 이상’. -/
abbrev bound18p4i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제20조제3항. 해양보호생물의 포획ㆍ채취 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조제3항제3호. 해양보호생물의 포획ㆍ채취 등 금지 중 ‘48시간 이내’. -/
abbrev bound20p3i3 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제20조제5항. 해양보호생물의 포획ㆍ채취 등 금지 중 ‘1년 이내’. -/
abbrev bound20p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제1항. 허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2항. 허가의 취소 중 ‘7일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제25조제1항. 해양보호구역의 지정ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제26조제2항. 해양보호구역의 지정절차 등 중 ‘30일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제1항. 해양보호구역에서의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제27조제1항제2호. 해양보호구역에서의 행위제한 등 중 ‘2배 이상’. -/
abbrev bound27p1i2 (multiple : Nat) : Prop :=
  multiple ≥ 2

/-- 제28조제1항. 해양보호구역의 관리계획 중 ‘5년마다’. -/
abbrev cycle28p1 (years : Nat) : Prop :=
  years = 5

/-- 제31조제5항. 긴급해양보호구역 중 ‘1년 이내’. -/
abbrev bound31p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제1항. 해양생물의 수출ㆍ수입 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제3항. 해양생물의 수출ㆍ수입 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조의2제1항. 국가해양생태공원의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제1항. 사업 인ㆍ허가등의 통보 중 ‘20일 이내’. -/
abbrev bound50p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제50조제2항. 사업 인ㆍ허가등의 통보 중 ‘1개월 이내’. -/
abbrev bound50p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제51조제1항. 해양생태계보전부담금의 강제징수 중 ‘30일 이상’. -/
abbrev bound51p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제53조제2항. 손실보상 중 ‘3개월 이내’. -/
abbrev bound53p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제58조. 보고 중 ‘2년마다’. -/
abbrev cycle58 (years : Nat) : Prop :=
  years = 2

/-- 제60조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle60s2 (years : Nat) : Prop :=
  years = 3

/-- 제61조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조. 벌칙 중 ‘3년 이하’. -/
abbrev bound61 (years : Nat) : Prop :=
  years ≤ 3

/-- 제61조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount61 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제62조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제62조. 벌칙 중 ‘2년 이하’. -/
abbrev bound62 (years : Nat) : Prop :=
  years ≤ 2

/-- 제62조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제63조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제63조. 벌칙 중 ‘1년 이하’. -/
abbrev bound63 (years : Nat) : Prop :=
  years ≤ 1

/-- 제63조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제63조의2. 해양보호생물의 포획 등의 가중처벌 중 ‘2배 이상 10배 이하’. -/
abbrev bound63s2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 10

/-- 제64조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare64 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제65조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제65조제2항. 과태료 중 ‘2백만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제65조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조제3항. 과태료 중 ‘1백만원 이하’(원 단위). -/
abbrev amount65p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MarineEcosystems
