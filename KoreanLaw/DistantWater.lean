import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 원양산업발전법 -/

namespace KoreanLaw.DistantWater

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«원양산업» : LegalTerm .distantWater :=
  ⟨"원양산업", "제2조제1호", "“원양산업”이란 제2호의 원양어업과 제3호의 원양어업관련사업을 영위하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«원양어업» : LegalTerm .distantWater :=
  ⟨"원양어업", "제2조제2호", "“원양어업”이란 대한민국국민이 해외수역에서 단독 또는 외국인과 합작(대한민국국민이 납입한 자본금 또는 보유한 의결권 등이 대통령령으로 정하는 기준 이상인 경우로 한정한다. 이하 같다)으로 수산동식물을 포획ㆍ채취하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«원양어업관련사업» : LegalTerm .distantWater :=
  ⟨"원양어업관련사업", "제2조제3호", "“원양어업관련사업”이란 대한민국국민이 단독 또는 외국인과 합작으로 원양어업에서 생산된 수산물과 해외에서 대통령령으로 정하는 방법으로 투자하여 생산한 수산물을 운반ㆍ가공ㆍ유통ㆍ판매 등을 하는 사업(양식 및 이에 부대되는 사업을 포함한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«원양산업자» : LegalTerm .distantWater :=
  ⟨"원양산업자", "제2조제4호", "“원양산업자”란 제2호에 따른 원양어업을 영위하는 자(이하 “원양어업자”라 한다)와 제3호에 따른 원양어업관련사업을 영위하는 자(이하 “원양어업관련사업자”라 한다)를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«원양산업종사자» : LegalTerm .distantWater :=
  ⟨"원양산업종사자", "제2조제5호", "“원양산업종사자”란 원양어업자에게 고용되어 원양어업에 종사하는 자(이하 “원양어업종사자”라 한다)와 원양어업관련사업자에게 고용되어 원양어업관련사업에 종사하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«조업활동» : LegalTerm .distantWater :=
  ⟨"조업활동", "제2조제6호", "“조업활동”이란 원양어업이나 원양어업에 관련된 탐색ㆍ집어(集魚), 어획물의 보관ㆍ저장ㆍ가공, 어획물 또는 그 제품의 운반(이하 “조업”이라 한다) 및 선박에 필요한 물건의 보급 등에 관한 행위를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«국제수산기구» : LegalTerm .distantWater :=
  ⟨"국제수산기구", "제2조제7호", "“국제수산기구”란 조약이나 국제적 협약ㆍ협정 등(이하 “국제법”이라 한다)에 따라 설립된 국제기구나 지역수산관리기구를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«보존관리조치» : LegalTerm .distantWater :=
  ⟨"보존관리조치", "제2조제8호", "“보존관리조치”란 국제법의 관련 규정에 따라 채택되고 적용된 하나 이상의 해양수산자원 종(種)의 보존 또는 관리를 위한 조치를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«기국» : LegalTerm .distantWater :=
  ⟨"기국", "제2조제9호", "“기국”(旗國)이란 어선 등의 국적을 알리기 위하여 게양하는 국기가 나타내는 국가를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«해외수역» : LegalTerm .distantWater :=
  ⟨"해외수역", "제2조제10호", "“해외수역”이란 동해ㆍ서해 및 동중국해와 북위 25도선 이북(以北), 동경 140도선 이서(以西)의 태평양해역을 제외한 해역을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«옵서버» : LegalTerm .distantWater :=
  ⟨"옵서버", "제2조제11호", "“옵서버”란 국제적 조업기준 준수 여부를 감시ㆍ감독하거나 과학적 조사를 위하여 승선(乘船)활동을 하는 자로서 해당 국가 또는 국제수산기구에서 지정하거나 선발한 자를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«불법어업» : LegalTerm .distantWater :=
  ⟨"불법어업", "제2조제12호", "“불법어업”이란 다음 각 목의 어업활동을 말한다.\n가. 한 국가의 관할 수역에서 자국 또는 외국 선박이 해당 국가의 허가 없이 조업하거나 법규를 위반하여 행하는 어업활동\n나. 국제수산기구의 가입국 선박이 해당 국제수산기구의 법적 구속력이 있는 보존관리조치 또는 관련 국제법의 규정을 위반하여 행하는 어업활동\n다. 국제수산기구에 협력하는 국가를 포함하여 해당 국가의 국내법규 또는 국제적 의무를 위반하여 행하는 어업활동"⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«비보고어업» : LegalTerm .distantWater :=
  ⟨"비보고어업", "제2조제13호", "“비보고어업”이란 다음 각 목의 어업활동을 말한다.\n가. 한 국가의 관할 수역에서 조업을 한 경우로서 해당 국가의 국내법규를 위반하여 관계 당국에 보고하지 아니하거나 거짓으로 보고하는 행위\n나. 국제수산기구 관할 수역에서 조업을 한 경우로서 해당 국제수산기구에서 정한 보고를 하지 아니하거나 거짓으로 보고하는 행위"⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«비규제어업» : LegalTerm .distantWater :=
  ⟨"비규제어업", "제2조제14호", "“비규제어업”이란 다음 각 목의 어업활동을 말한다.\n가. 국제수산기구 관할 수역에서 무국적선박, 비가입국 또는 실질적인 비가입국의 국적선이 해당 국제수산기구의 보존관리조치에 벗어나게 행동하거나 이를 위반하여 행하는 어업활동\n나. 국제수산기구의 보존관리조치가 없는 수역이나 어족자원에 대하여 국제법에 따른 해양생물자원 보존을 위한 국가의 책임을 따르지 아니하는 방식으로 행하여지는 어업활동"⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«연안국» : LegalTerm .distantWater :=
  ⟨"연안국", "제2조제15호", "“연안국”이란 영토의 가장자리가 바다에 잇닿아 있는 국가를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«해외수산자원» : LegalTerm .distantWater :=
  ⟨"해외수산자원", "제2조제16호", "“해외수산자원”이란 원양산업에서 생산ㆍ가공 등을 하는 수산물(「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호바목에 따른 바이오에너지의 원료를 획득하기 위한 수산물을 포함한다)로서 해양수산부령으로 정하는 것을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«전재» : LegalTerm .distantWater :=
  ⟨"전재", "제2조제17호", "“전재”(轉載)란 한 선박에서 보관하고 있는 수산물(수산물을 원료 또는 재료로 하여 제조ㆍ가공된 제품을 포함한다. 이하 이 조 및 제26조제2항에서 같다)의 전부 또는 일부를 다른 선박으로 옮겨 싣는 것을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«양륙» : LegalTerm .distantWater :=
  ⟨"양륙", "제2조제18호", "“양륙”(揚陸)이란 선박에서 보관하고 있는 수산물의 전부 또는 일부를 육상으로 옮기는 것을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«어획증명서» : LegalTerm .distantWater :=
  ⟨"어획증명서", "제2조제19호", "“어획증명서”란 어획물이 합법적으로 어획되었다는 사실을 증명하기 위하여 기국의 권한 있는 행정기관이 검증하고 발급한 문서를 말한다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«원양산업협회» : Institution .distantWater :=
  ⟨"원양산업협회", "제28조제1항", .optional, "원양산업자는 원양산업의 건전한 발전과 공동이익을 도모하기 위하여 대통령령으로 정하는 바에 따라 해양수산부장관의 인가를 받아 원양산업협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조의2. 자료제공 요청. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제34조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제33조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 원양산업발전종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제9항. 원양어업허가 및 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p9 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조의2제1항. 원양어업허가의 유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의3제2항. 원양어업허가를 받은 자의 지위 승계 중 ‘90일 이내’. -/
abbrev bound6s3p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제6조의3제6항. 원양어업허가를 받은 자의 지위 승계 중 ‘6개월 이내’. -/
abbrev bound6s3p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제6조의3제6항. 원양어업허가를 받은 자의 지위 승계 중 ‘6개월 이내’. -/
abbrev bound6s3p6n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제1항. 원양어업허가 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제8조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 원양어업허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제1항. 원양어업허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제1항. 휴업의 신고 중 ‘1년 이상’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제13조제2항. 원양어업자등의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제13조의2. 자료제공 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제3항. 항만국 검색 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조의2제1항. 고위험군 선박의 특별관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의2제1항제1호. 고위험군 선박의 특별관리 중 ‘2회 이상’. -/
abbrev bound15s2p1i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제15조의2제2항. 고위험군 선박의 특별관리 중 ‘매년’의 주기. -/
abbrev annual15s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제24조제1항. 공동신고 등 중 ‘2인 이상’. -/
abbrev bound24p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제24조제4항. 공동신고 등 중 ‘2인 이상’. -/
abbrev bound24p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제26조의3제1항. 원양어선 안전성 개선을 위한 자금조성 중 ‘매년’의 주기. -/
abbrev annual26s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제28조의2제5항. 안전관리지침의 작성 등 중 ‘10일 이내’. -/
abbrev bound28s2p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제31조의2제1항. 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의2제1항. 과징금 처분 중 ‘5년 이내’. -/
abbrev bound31s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조의2제1항. 과징금 처분 중 ‘2회 이상’. -/
abbrev bound31s2p1n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제31조의2제1항. 과징금 처분 중 ‘5년 이내’. -/
abbrev bound31s2p1n3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조의2제1항. 과징금 처분 중 ‘2회 이상’. -/
abbrev bound31s2p1n4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제31조의2제2항. 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의2제2항. 과징금 처분 중 ‘5년 이내’. -/
abbrev bound31s2p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조의2제2항. 과징금 처분 중 ‘2회 이상’. -/
abbrev bound31s2p2n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제31조의2제2항. 과징금 처분 중 ‘5년 이내’. -/
abbrev bound31s2p2n3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조의2제2항. 과징금 처분 중 ‘2회 이상’. -/
abbrev bound31s2p2n4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제31조의2제6항. 과징금 처분 중 ‘매년’의 주기. -/
abbrev annual31s2p6 (years : Nat) : Prop :=
  years = 1

/-- 제33조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조제1항. 벌칙 중 ‘5배 이하’. -/
abbrev bound33p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제33조제1항. 벌칙 중 ‘5년 이내’. -/
abbrev bound33p1n3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조제1항. 벌칙 중 ‘2회 이상’. -/
abbrev bound33p1n4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제33조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound33p1n5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조제1항. 벌칙 중 ‘8배 이하’. -/
abbrev bound33p1n6 (multiple : Nat) : Prop :=
  multiple ≤ 8

/-- 제33조제1항. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제33조제1항. 벌칙 중 ‘10억원 이하’(원 단위). -/
abbrev amount33p1n2 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제33조제1항. 벌칙 중 ‘16억원 이하’(원 단위). -/
abbrev amount33p1n3 (won : Nat) : Prop :=
  won ≤ 1600000000

/-- 제33조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound33p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제33조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound33p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare34 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제36조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item1s2 item2 item3 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item6 ∨ item7

/-- 제36조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제36조제1항제1호의2. 과태료 중 ‘90일 이내’. -/
abbrev bound36p1i1s2 (days : Nat) : Prop :=
  days ≤ 90

end KoreanLaw.DistantWater
