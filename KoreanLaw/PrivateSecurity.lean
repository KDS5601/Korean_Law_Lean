import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경비업법 -/

namespace KoreanLaw.PrivateSecurity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«경비업» : LegalTerm .privateSecurity :=
  ⟨"경비업", "제2조제1호", "“경비업”이라 함은 다음 각목의 1에 해당하는 업무(이하 “경비업무”라 한다)의 전부 또는 일부를 도급받아 행하는 영업을 말한다.\n가. 시설경비업무 : 경비를 필요로 하는 시설 및 장소(이하 “경비대상시설”이라 한다)에서의 도난ㆍ화재 그 밖의 혼잡 등으로 인한 위험발생을 방지하는 업무\n나. 호송경비업무 : 운반중에 있는 현금ㆍ유가증권ㆍ귀금속ㆍ상품 그 밖의 물건에 대하여 도난ㆍ화재 등 위험발생을 방지하는 업무\n다. 신변보호업무 : 사람의 생명이나 신체에 대한 위해의 발생을 방지하고 그 신변을 보호하는 업무\n라. 기계경비업무 : 경비대상시설에 설치한 기기에 의하여 감지ㆍ송신된 정보를 그 경비대상시설외의 장소에 설치한 관제시설의 기기로 수신하여 도난ㆍ화재 등 위험발생을 방지하는 업무\n마. 특수경비업무 : 공항(항공기를 포함한다) 등 대통령령이 정하는 국가중요시설(이하 “국가중요시설”이라 한다)의 경비 및 도난ㆍ화재 그 밖의 위험발생을 방지하는 업무\n바. 혼잡ㆍ교통유도경비업무: 도로에 접속한 공사현장 및 사람과 차량의 통행에 위험이 있는 장소 또는 도로를 점유하는 행사장 등에서 교통사고나 그 밖의 혼잡 등으로 인한 위험발생을 방지하는 업무"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«경비지도사» : LegalTerm .privateSecurity :=
  ⟨"경비지도사", "제2조제2호", "“경비지도사”라 함은 경비원을 지도ㆍ감독 및 교육하는 자를 말하며 일반경비지도사와 기계경비지도사로 구분한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«경비원» : LegalTerm .privateSecurity :=
  ⟨"경비원", "제2조제3호", "“경비원”이라 함은 제4조제1항의 규정에 의하여 경비업의 허가를 받은 법인(이하 “경비업자”라 한다)이 채용한 고용인으로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 일반경비원 : 제1호 가목부터 라목까지 및 바목의 경비업무를 수행하는 자\n나. 특수경비원 : 제1호 마목의 경비업무를 수행하는 자"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«무기» : LegalTerm .privateSecurity :=
  ⟨"무기", "제2조제4호", "“무기”라 함은 인명 또는 신체에 위해를 가할 수 있도록 제작된 권총ㆍ소총 등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«집단민원현장» : LegalTerm .privateSecurity :=
  ⟨"집단민원현장", "제2조제5호", "“집단민원현장”이란 다음 각 목의 장소를 말한다.\n가. 「노동조합 및 노동관계조정법」에 따라 노동관계 당사자가 노동쟁의 조정신청을 한 사업장 또는 쟁의행위가 발생한 사업장\n나. 「도시 및 주거환경정비법」에 따른 정비사업과 관련하여 이해대립이 있어 다툼이 있는 장소\n다. 특정 시설물의 설치와 관련하여 민원이 있는 장소\n라. 주주총회와 관련하여 이해대립이 있어 다툼이 있는 장소\n마. 건물ㆍ토지 등 부동산 및 동산에 대한 소유권ㆍ운영권ㆍ관리권ㆍ점유권 등 법적 권리에 대한 이해대립이 있어 다툼이 있는 장소\n바. 100명 이상의 사람이 모이는 국제ㆍ문화ㆍ예술ㆍ체육 행사장\n사. 「행정대집행법」에 따라 대집행을 하는 장소"⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«경비협회» : Institution .privateSecurity :=
  ⟨"경비협회", "제22조제1항", .optional, "경비업자는 경비업무의 건전한 발전과 경비원의 자질향상 및 교육훈련 등을 위하여 대통령령이 정하는 바에 따라 경비협회를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조의2제2항. 집단민원현장의 경비인력 배치. 발생 3개월 전까지 직접 고용해 업무 중인 피고용인은 제외한다. -/
abbrev deployment (people : Nat) (priorEmployee direct contracted : Prop) : Prop :=
  20 ≤ people ∧ ¬priorEmployee → ¬direct ∧ contracted

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항제1호. 경비업의 허가 중 ‘1억원 이상’(원 단위). -/
abbrev amount4p2i1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제4조제3항. 경비업의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조의2제2항. 경비업무 도급인 등의 의무 중 ‘20명 이상’. -/
abbrev bound7s2p2 (people : Nat) : Prop :=
  people ≥ 20

/-- 제10조제1항. 경비지도사 및 경비원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제10조제2항. 경비지도사 및 경비원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제2항제1호. 경비지도사 및 경비원의 결격사유 중 ‘60세 이상’. -/
abbrev bound10p2i1 (age : Nat) : Prop :=
  age ≥ 60

/-- 제11조제3항. 경비지도사의 시험 등 중 ‘1회 이상’. -/
abbrev bound11p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제11조제3항. 경비지도사의 시험 등 중 ‘매년’의 주기. -/
abbrev annual11p3 (years : Nat) : Prop :=
  years = 1

/-- 제11조의4제1항. 경비지도사 교육기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조의3제1항. 경비원 교육기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조의3제1항. 경비원 교육기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound13s3p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조제8항제1호. 특수경비원의 직무 및 무기사용 등 중 ‘3회 이상’. -/
abbrev bound14p8i1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제15조제4항. 특수경비원의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제4항제3호. 특수경비원의 의무 중 ‘14세 미만’. -/
abbrev bound15p4i3 (age : Nat) : Prop :=
  age < 14

/-- 제18조제6항. 경비원의 명부와 배치허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제8항. 경비원의 명부와 배치허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p8 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 경비업 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제19조제1항제4호. 경비업 허가의 취소 등 중 ‘2년 이내’. -/
abbrev bound19p1i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조제1항제4호. 경비업 허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound19p1i4n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제1항제5호. 경비업 허가의 취소 등 중 ‘2년 이내’. -/
abbrev bound19p1i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조제2항. 경비업 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제19조제2항. 경비업 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound19p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제1항. 경비지도사자격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제2항. 경비지도사자격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제4항. 감독 중 ‘48시간 이내’. -/
abbrev bound24p4 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제28조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제28조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제28조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제2항제5호. 벌칙 중 ‘20명 이상’. -/
abbrev bound28p2i5 (people : Nat) : Prop :=
  people ≥ 20

/-- 제28조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound28p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound28p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item3s2 item4 item4s2 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제31조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PrivateSecurity
