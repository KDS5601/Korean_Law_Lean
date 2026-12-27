import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자연공원법 -/

namespace KoreanLaw.NatureParks

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자연공원» : LegalTerm .natureParks :=
  ⟨"자연공원", "제2조제1호", "\"자연공원\"이란 국립공원ㆍ도립공원ㆍ군립공원(郡立公園) 및 지질공원을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국립공원» : LegalTerm .natureParks :=
  ⟨"국립공원", "제2조제2호", "\"국립공원\"이란 우리나라의 자연생태계나 자연 및 문화경관(이하 \"경관\"이라 한다)을 대표할 만한 지역으로서 제4조 및 제4조의2에 따라 지정된 공원을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«도립공원» : LegalTerm .natureParks :=
  ⟨"도립공원", "제2조제3호", "\"도립공원\"이란 도 및 특별자치도(이하 \"도\"라 한다)의 자연생태계나 경관을 대표할 만한 지역으로서 제4조 및 제4조의3에 따라 지정된 공원을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«광역시립공원» : LegalTerm .natureParks :=
  ⟨"광역시립공원", "제2조제3호의2", "\"광역시립공원\"이란 특별시ㆍ광역시ㆍ특별자치시(이하 \"광역시\"라 한다)의 자연생태계나 경관을 대표할 만한 지역으로서 제4조 및 제4조의3에 따라 지정된 공원을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«군립공원» : LegalTerm .natureParks :=
  ⟨"군립공원", "제2조제4호", "\"군립공원\"이란 군의 자연생태계나 경관을 대표할 만한 지역으로서 제4조 및 제4조의4에 따라 지정된 공원을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«시립공원» : LegalTerm .natureParks :=
  ⟨"시립공원", "제2조제4호의2", "\"시립공원\"이란 시의 자연생태계나 경관을 대표할 만한 지역으로서 제4조 및 제4조의4에 따라 지정된 공원을 말한다."⟩

/-- 제2조제4호의3. 정의 선언. -/
def «정의».«구립공원» : LegalTerm .natureParks :=
  ⟨"구립공원", "제2조제4호의3", "\"구립공원\"이란 자치구의 자연생태계나 경관을 대표할 만한 지역으로서 제4조 및 제4조의4에 따라 지정된 공원을 말한다."⟩

/-- 제2조제4호의4. 정의 선언. -/
def «정의».«지질공원» : LegalTerm .natureParks :=
  ⟨"지질공원", "제2조제4호의4", "\"지질공원\"이란 지구과학적으로 중요하고 경관이 우수한 지역으로서 이를 보전하고 교육ㆍ관광 사업 등에 활용하기 위하여 제36조의3에 따라 기후에너지환경부장관이 지정한 공원을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공원구역» : LegalTerm .natureParks :=
  ⟨"공원구역", "제2조제5호", "\"공원구역\"이란 자연공원으로 지정된 구역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공원기본계획» : LegalTerm .natureParks :=
  ⟨"공원기본계획", "제2조제6호", "\"공원기본계획\"이란 자연공원을 보전ㆍ이용ㆍ관리하기 위하여 장기적인 발전방향을 제시하는 종합계획으로서 공원계획과 공원별 보전ㆍ관리계획의 지침이 되는 계획을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공원계획» : LegalTerm .natureParks :=
  ⟨"공원계획", "제2조제7호", "\"공원계획\"이란 자연공원을 보전ㆍ관리하고 알맞게 이용하도록 하기 위한 용도지구의 결정, 공원시설의 설치, 건축물의 철거ㆍ이전, 그 밖의 행위 제한 및 토지 이용 등에 관한 계획을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«공원별 보전ㆍ관리계획» : LegalTerm .natureParks :=
  ⟨"공원별 보전ㆍ관리계획", "제2조제8호", "\"공원별 보전ㆍ관리계획\"이란 동식물 보호, 훼손지 복원, 탐방객 안전관리 및 환경오염 예방 등 공원계획 외의 자연공원을 보전ㆍ관리하기 위한 계획을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«공원사업» : LegalTerm .natureParks :=
  ⟨"공원사업", "제2조제9호", "\"공원사업\"이란 공원계획과 공원별 보전ㆍ관리계획에 따라 시행하는 사업을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«공원시설» : LegalTerm .natureParks :=
  ⟨"공원시설", "제2조제10호", "\"공원시설\"이란 자연공원을 보전ㆍ관리 또는 이용하기 위하여 공원계획에 따라 자연공원에 설치하는 시설(공원계획에 따라 자연공원 밖에 설치하는 진입도로, 주차시설 또는 공원사무소를 포함한다)로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«공원자원» : LegalTerm .natureParks :=
  ⟨"공원자원", "제2조제11호", "\"공원자원\"이란 자연공원의 자연생태계, 자연경관 및 문화경관 등 자연공원을 구성하는 유형ㆍ무형의 자원을 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«국립공원위원회» : Institution .natureParks :=
  ⟨"국립공원위원회", "제9조제1항", .required, "제10조에 따른 사항을 심의하기 위하여 기후에너지환경부에 국립공원위원회를 두고, 도에 도립공원위원회를, 광역시에 광역시립공원위원회를 각각 두며, 군에 군립공원위원회를, 시에 시립공원위원회를, 자치구에 구립공원위원회를 각각 둔다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«광역시립공원위원회» : Institution .natureParks :=
  ⟨"광역시립공원위원회", "제9조제1항", .required, "제10조에 따른 사항을 심의하기 위하여 기후에너지환경부에 국립공원위원회를 두고, 도에 도립공원위원회를, 광역시에 광역시립공원위원회를 각각 두며, 군에 군립공원위원회를, 시에 시립공원위원회를, 자치구에 구립공원위원회를 각각 둔다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«구립공원위원회» : Institution .natureParks :=
  ⟨"구립공원위원회", "제9조제1항", .required, "제10조에 따른 사항을 심의하기 위하여 기후에너지환경부에 국립공원위원회를 두고, 도에 도립공원위원회를, 광역시에 광역시립공원위원회를 각각 두며, 군에 군립공원위원회를, 시에 시립공원위원회를, 자치구에 구립공원위원회를 각각 둔다."⟩

/-- 제81조제1항. 설치 선언. -/
def «설치».«한국자연공원협회» : Institution .natureParks :=
  ⟨"한국자연공원협회", "제81조제1항", .required, "자연공원의 보전 및 이용에 관한 홍보ㆍ지도, 자원조사 및 그 밖에 기후에너지환경부령으로 정하는 사업을 하기 위하여 한국자연공원협회(이하 \"협회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조의2제2항. 의견 제시ㆍ협의 요청 후 30일 내 의견 제출 의무와 특별한 사유의 예외. -/
abbrev opinion (requested specialReason submitted : Prop) (daysElapsed : Nat) : Prop :=
  requested ∧ ¬specialReason → submitted ∧ daysElapsed ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 국립공원의 날 중 ‘매년’의 주기. -/
abbrev annual3s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조의2제2항. 국립공원의 지정 절차 중 ‘30일 이내’. -/
abbrev bound4s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제4조의3제3항. 도립공원ㆍ광역시립공원의 지정 절차 중 ‘30일 이내’. -/
abbrev bound4s3p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제4조의4제3항. 군립공원ㆍ시립공원ㆍ구립공원의 지정 절차 중 ‘30일 이내’. -/
abbrev bound4s4p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제1항. 자연공원의 지정 해제 또는 구역 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 공원기본계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 10

/-- 제15조제2항. 공원계획의 변경 등 중 ‘10년마다’. -/
abbrev cycle15p2 (years : Nat) : Prop :=
  years = 10

/-- 제15조제2항. 공원계획의 변경 등 중 ‘5년마다’. -/
abbrev cycle15p2n2 (years : Nat) : Prop :=
  years = 5

/-- 제17조의3제1항. 공원별 보전ㆍ관리계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle17s3p1 (years : Nat) : Prop :=
  years = 10

/-- 제17조의3제1항. 공원별 보전ㆍ관리계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle17s3p1n2 (years : Nat) : Prop :=
  years = 5

/-- 제20조제3항. 공원관리청이 아닌 자의 공원사업의 시행 및 공원시설의 관리 중 ‘3분의 2 이상’. -/
abbrev ratio20p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제23조제1항. 행위허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제24조의3제1항. 관계인 등에 대한 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조. 자연공원의 형상 변경에 관한 협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제27조제1항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제28조제1항. 출입 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조제1항. 법령 위반 등에 대한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제2항. 법령 위반 등에 대한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제2항. 법령 위반 등에 대한 처분 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation30p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제1항. 대집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조. 감독처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제1항. 공원자원의 조사 중 ‘5년마다’. -/
abbrev cycle36p1 (years : Nat) : Prop :=
  years = 5

/-- 제36조의4제1항. 지질공원의 지정 취소 등 중 ‘4년마다’. -/
abbrev cycle36s4p1 (years : Nat) : Prop :=
  years = 4

/-- 제77조제1항. 토지매수의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조제1항. 매수청구의 절차 등 중 ‘3개월 이내’. -/
abbrev bound78p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제82조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem82 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제82조. 벌칙 중 ‘3년 이하’. -/
abbrev bound82 (years : Nat) : Prop :=
  years ≤ 3

/-- 제82조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount82 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제83조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem83 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제83조. 벌칙 중 ‘2년 이하’. -/
abbrev bound83 (years : Nat) : Prop :=
  years ≤ 2

/-- 제83조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount83 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제84조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제84조. 벌칙 중 ‘1년 이하’. -/
abbrev bound84 (years : Nat) : Prop :=
  years ≤ 1

/-- 제84조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount84 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제85조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare85 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제86조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 item4 item5 item6 item6s2 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2

/-- 제86조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount86p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제86조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount86p2 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제86조제3항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount86p3 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제86조제4항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount86p4 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.NatureParks
