import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도시교통정비 촉진법 -/

namespace KoreanLaw.UrbanTransport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«교통수단» : LegalTerm .urbanTransport :=
  ⟨"교통수단", "제2조제1호", "“교통수단”이란 사람이나 물건을 한 지점에서 다른 지점으로 이동하는 데에 이용되는 버스ㆍ열차(도시철도의 열차를 포함한다), 자전거, 그 밖에 대통령령으로 정하는 운반수단을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«개인형 교통수단» : LegalTerm .urbanTransport :=
  ⟨"개인형 교통수단", "제2조제1호의2", "“개인형 교통수단”이란 전기를 동력으로 하는 1인용 이동보조기구를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«교통시설» : LegalTerm .urbanTransport :=
  ⟨"교통시설", "제2조제2호", "“교통시설”이란 교통수단의 운행에 필요한 도로ㆍ주차장ㆍ여객자동차터미널ㆍ화물터미널ㆍ철도ㆍ도시철도ㆍ공항ㆍ항만 및 환승시설 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«환승시설» : LegalTerm .urbanTransport :=
  ⟨"환승시설", "제2조제3호", "“환승시설”이란 교통수단의 이용자가 다른 교통수단을 편리하게 이용할 수 있게 하기 위하여 철도역ㆍ도시철도역ㆍ정류소ㆍ여객자동차터미널 및 화물터미널 등의 기능을 복합적으로 제공하는 시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«교통체계관리» : LegalTerm .urbanTransport :=
  ⟨"교통체계관리", "제2조제4호", "“교통체계관리”란 교통시설의 효율을 극대화하기 위하여 행하는 모든 행위를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«교통영향평가» : LegalTerm .urbanTransport :=
  ⟨"교통영향평가", "제2조제5호", "“교통영향평가”란 해당 사업의 시행에 따라 발생하는 교통량ㆍ교통흐름의 변화 및 교통안전에 미치는 영향(이하 “교통영향”이라 한다)을 조사ㆍ예측ㆍ평가하고 그와 관련된 각종 문제점을 최소화할 수 있는 방안을 마련하는 행위를 말한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«교통영향평가기술자» : LegalTerm .urbanTransport :=
  ⟨"교통영향평가기술자", "제2조제5호의2", "“교통영향평가기술자”란 교통영향평가에 관한 업무를 수행하는 사람으로서 제32조의2에 따라 국토교통부장관으로부터 인정을 받은 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«시설물» : LegalTerm .urbanTransport :=
  ⟨"시설물", "제2조제6호", "“시설물”이란 「건축법」 제2조제1항제2호에 따른 건축물과 골프연습장ㆍ옥외관람시설 등 대통령령으로 정하는 구축물(構築物)을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«교통수요관리» : LegalTerm .urbanTransport :=
  ⟨"교통수요관리", "제2조제7호", "“교통수요관리”란 교통혼잡을 완화(緩和)하기 위하여 교통혼잡 발생의 주요 원인이 되는 자동차의 통행을 줄이거나 통행 유형을 시간적ㆍ공간적으로 분산하거나 교통수단 이용자에게 다른 교통수단으로 전환하도록 유도하여 통행량을 분산시키거나 감소시키는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«혼잡통행료» : LegalTerm .urbanTransport :=
  ⟨"혼잡통행료", "제2조제8호", "“혼잡통행료”란 교통혼잡을 완화하기 위하여 교통혼잡이 심한 도로나 지역을 통행하는 차량이용자에게 통행수단 및 통행경로ㆍ시간 등의 변경을 유도하기 위하여 부과하는 경제적 부담을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«교통유발부담금» : LegalTerm .urbanTransport :=
  ⟨"교통유발부담금", "제2조제9호", "“교통유발부담금(交通誘發負擔金)”이란 교통혼잡을 완화하기 위하여 원인자 부담의 원칙에 따라 혼잡을 유발하는 시설물에 부과하는 경제적 부담을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«보행ㆍ자전거ㆍ대중교통 통합교통체계» : LegalTerm .urbanTransport :=
  ⟨"보행ㆍ자전거ㆍ대중교통 통합교통체계", "제2조제10호", "“보행ㆍ자전거ㆍ대중교통 통합교통체계”란 대중교통의 접근성 보완을 위하여 보행ㆍ자전거ㆍ버스ㆍ열차(도시철도의 열차를 포함한다)와 토지이용 등이 통합적으로 운영ㆍ관리되어 대중교통의 접근성과 편의성이 강화되는 교통체계를 말한다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«교통영향평가심의위원회» : Institution .urbanTransport :=
  ⟨"교통영향평가심의위원회", "제19조제1항", .required, "승인관청이나 승인등을 받지 아니하여도 되는 사업자는 교통영향평가서를 심의하기 위하여 그 소속으로 교통영향평가심의위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제41조제1항. 부담금을 부과할 수 있는 날부터 5년간 미부과한 경우 부과 금지. -/
abbrev levyLimit (unassessedFiveYears mayLevy : Prop) : Prop :=
  unassessedFiveYears → ¬mayLevy

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 도시교통정비 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제7조제1항. 기본계획의 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제2항. 도시교통정비 중기계획 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제15조제2항. 교통영향평가의 실시대상 지역 및 사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제5항. 교통영향평가서의 제출ㆍ검토 등 중 ‘3개월 이내’. -/
abbrev bound16p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조제2항. 교통영향평가서의 심의 중 ‘4분의 1 이상’. -/
abbrev ratio17p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제17조제4항. 교통영향평가서의 심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제2항. 이행의무사항의 이행 여부 확인 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조의2제3항. 사후관리 중 ‘180일 이내’. -/
abbrev bound24s2p3 (days : Nat) : Prop :=
  days ≤ 180

/-- 제26조제3항. 교통영향평가대행자의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제1항. 교통영향평가대행자의 등록취소 또는 업무정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제29조제1항. 교통영향평가대행자의 등록취소 또는 업무정지 등 중 ‘6개월 이내’. -/
abbrev bound29p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제1항제2호. 교통영향평가대행자의 등록취소 또는 업무정지 등 중 ‘1년 이내’. -/
abbrev bound29p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제1항제3호. 교통영향평가대행자의 등록취소 또는 업무정지 등 중 ‘2년 이내’. -/
abbrev bound29p1i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조제1항제3호. 교통영향평가대행자의 등록취소 또는 업무정지 등 중 ‘2년 이상’. -/
abbrev bound29p1i3n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제29조제1항제6호. 교통영향평가대행자의 등록취소 또는 업무정지 등 중 ‘3개월 이내’. -/
abbrev bound29p1i6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제31조제2항. 교통영향평가대행자의 행정처분 공고 중 ‘1회 이상’. -/
abbrev bound31p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제31조제2항. 교통영향평가대행자의 행정처분 공고 중 ‘매년’의 주기. -/
abbrev annual31p2 (years : Nat) : Prop :=
  years = 1

/-- 제32조의3제1항. 교통영향평가기술자의 인정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s3p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제32조의3제2항. 교통영향평가기술자의 인정취소 등 중 ‘3년 이내’. -/
abbrev bound32s3p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조의5제1항. 교통영향평가교육훈련기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조의5제1항. 교통영향평가교육훈련기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound32s5p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조의5제2항. 교통영향평가교육훈련기관의 지정취소 등 중 ‘2년 이내’. -/
abbrev bound32s5p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조제1항. 자동차의 운행제한 중 ‘30일 이내’. -/
abbrev bound34p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제35조제4항. 혼잡통행료의 부과ㆍ징수 등 중 ‘100분의 50 이상’. -/
abbrev ratio35p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제36조제1항. 교통유발부담금의 부과ㆍ징수 중 ‘매년’의 주기. -/
abbrev annual36p1 (years : Nat) : Prop :=
  years = 1

/-- 제36조제2항. 교통유발부담금의 부과ㆍ징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제8항. 교통유발부담금의 부과ㆍ징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조. 부담금의 경감 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1호. 부담금의 경감 중 ‘30일 이상’. -/
abbrev bound38i1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제40조제1항. 가산금 및 독촉 중 ‘20일 이내’. -/
abbrev bound40p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제40조제1항. 가산금 및 독촉 중 ‘15일 이내’. -/
abbrev bound40p1n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제46조제4항. 목표 관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation46p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제47조. 특별관리구역 등의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조의2제1항. 교통영향평가 대행실적 보고 및 관리 중 ‘30일 이내’. -/
abbrev bound51s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제54조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제57조. 벌칙 중 ‘3년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제58조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1s2 item1s3 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제58조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제58조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제58조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제58조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound58p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount58p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제60조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제60조제3항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount60p3 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제60조제4항. 과태료 중 ‘5만원 이하’(원 단위). -/
abbrev amount60p4 (won : Nat) : Prop :=
  won ≤ 50000

end KoreanLaw.UrbanTransport
