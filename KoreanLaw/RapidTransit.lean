import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 간선급행버스체계의 건설 및 운영에 관한 특별법 -/

namespace KoreanLaw.RapidTransit

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«간선급행버스체계» : LegalTerm .rapidTransit :=
  ⟨"간선급행버스체계", "제2조제1호", "\"간선급행버스체계\"란 대도시권등에서 건설ㆍ운영하는 「대중교통의 육성 및 이용촉진에 관한 법률」 제2조제5호에 따른 간선급행버스체계로서 전용주행로, 간선급행버스체계교차로, 정류소 등 대통령령으로 정하는 체계시설과 전용차량을 갖추고 운영하는 교통체계를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대도시권등» : LegalTerm .rapidTransit :=
  ⟨"대도시권등", "제2조제2호", "\"대도시권등\"이란 「대도시권 광역교통 관리에 관한 특별법」 제2조제1호에 따른 대도시권과 「도시교통정비 촉진법」 제3조제1항에 따른 도시교통정비지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«체계시설» : LegalTerm .rapidTransit :=
  ⟨"체계시설", "제2조제3호", "\"체계시설\"이란 간선급행버스체계의 운영에 필요한 다음 각 목의 어느 하나에 해당하는 시설 및 그 부지를 말한다.\n가. 전용주행로: 전용차량만 이용할 수 있는 전용도로ㆍ전용차로 및 그 부속시설\n나. 간선급행버스체계교차로: 고가 또는 지하차도 등의 입체시설이나 신호 또는 제어설비 등을 통하여 간선급행버스체계차량의 우선 이용을 지원하는 교차로 및 그 부속시설\n다. 환승시설: 전용차량의 여객이 다른 교통수단으로 환승할 수 있도록 하는 「도시교통정비 촉진법」 제2조제3호에 따른 환승시설\n라. 그 밖에 간선급행버스체계의 건설ㆍ유지보수 및 운영을 위한 시설로서 대통령령으로 정하는 시설"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전용차량» : LegalTerm .rapidTransit :=
  ⟨"전용차량", "제2조제4호", "\"전용차량\"이란 전용주행로의 통행권을 가지는 자동차로서 대통령령으로 정하는 자동차를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«체계건설사업» : LegalTerm .rapidTransit :=
  ⟨"체계건설사업", "제2조제5호", "\"체계건설사업\"이란 간선급행버스체계를 건설하기 위한 다음 각 목의 사업을 말한다.\n가. 체계시설의 건설 또는 개량\n나. 체계시설의 건설로 주거지를 상실하는 자를 위한 주거시설 등 생활편익시설의 조성\n다. 제13조제1항에 따라 설치하는 대체공공시설등의 건설"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«광역간선급행버스체계» : LegalTerm .rapidTransit :=
  ⟨"광역간선급행버스체계", "제2조제6호", "\"광역간선급행버스체계\"란 둘 이상의 특별시ㆍ광역시ㆍ특별자치시ㆍ특별자치도 또는 도(이하 \"시ㆍ도\"라 한다)를 경유하는 간선급행버스체계를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조제2항. 면허권자의 제1항 신고 접수일부터 수리 여부 통지. -/
abbrev acceptanceNotice (received notifiedReporter : Prop) (days : Nat) : Prop :=
  received → notifiedReporter ∧ days ≤ 5

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 간선급행버스체계 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제2항. 간선급행버스체계 개발계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조. 체계건설사업의 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제9항. 실시계획의 승인 중 ‘3년 이내’. -/
abbrev bound7p9 (years : Nat) : Prop :=
  years ≤ 3

/-- 제11조제3항. 국유ㆍ공유재산의 대부 등 중 ‘60일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제2항. 운송사업 면허 등 중 ‘6년 이내’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 6

/-- 제19조제6항. 운송사업 면허 등 중 ‘90일 이내’. -/
abbrev bound19p6 (days : Nat) : Prop :=
  days ≤ 90

/-- 제19조제7항. 운송사업 면허 등 중 ‘5일 이내’. -/
abbrev bound19p7 (days : Nat) : Prop :=
  days ≤ 5

/-- 제21조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제3항. 운임신고 중 ‘7일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제24조제2항. 운송약관 중 ‘5일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제25조제2항. 사업계획의 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항. 사업계획의 변경 중 ‘7일 이내’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제34조제2항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 면허취소 등 중 ‘6개월 이내’. -/
abbrev bound35p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제1항제7호. 면허취소 등 중 ‘3개월 이내’. -/
abbrev bound35p1i7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제35조제1항제8호. 면허취소 등 중 ‘3개월 이내’. -/
abbrev bound35p1i8 (months : Nat) : Prop :=
  months ≤ 3

/-- 제35조제1항제8호. 면허취소 등 중 ‘60일 이내’. -/
abbrev bound35p1i8n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제35조제1항제15호. 면허취소 등 중 ‘3회 이상’. -/
abbrev bound35p1i15 (times : Nat) : Prop :=
  times ≥ 3

/-- 제35조제1항제17호. 면허취소 등 중 ‘3회 이상’. -/
abbrev bound35p1i17 (times : Nat) : Prop :=
  times ≥ 3

/-- 제35조제1항제22호. 면허취소 등 중 ‘3명 이상’. -/
abbrev bound35p1i22 (people : Nat) : Prop :=
  people ≥ 3

/-- 제35조제1항제22호의2. 면허취소 등 중 ‘2건 이상’. -/
abbrev bound35p1i22s2 (cases : Nat) : Prop :=
  cases ≥ 2

/-- 제35조의2제1항. 과징금 처분 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제36조제1항. 운수종사자의 자격 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조제1항. 운수종사자의 자격 취소 등 중 ‘6개월 이내’. -/
abbrev bound36p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조. 벌칙 중 ‘2년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare41 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제42조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제42조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제3항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount42p3 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제42조제4항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount42p4 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.RapidTransit
