import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 할부거래에 관한 법률 -/

namespace KoreanLaw.InstallmentSales

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«할부계약» : LegalTerm .installmentSales :=
  ⟨"할부계약", "제2조제1호", "“할부계약”이란 계약의 명칭ㆍ형식이 어떠하든 재화나 용역(일정한 시설을 이용하거나 용역을 제공받을 수 있는 권리를 포함한다)(이하 “재화등”이라 한다)에 관한 다음 각 목의 계약(제2호에 따른 선불식 할부계약에 해당하는 경우는 제외한다)을 말한다.\n가. 소비자가 사업자에게 재화의 대금(代金)이나 용역의 대가(이하 “재화등의 대금”이라 한다)를 2개월 이상의 기간에 걸쳐 3회 이상 나누어 지급하고, 재화등의 대금을 완납하기 전에 재화의 공급이나 용역의 제공(이하 “재화등의 공급”이라 한다)을 받기로 하는 계약(이하 “직접할부계약”이라 한다)\n나. 소비자가 신용제공자에게 재화등의 대금을 2개월 이상의 기간에 걸쳐 3회 이상 나누어 지급하고, 재화등의 대금을 완납하기 전에 사업자로부터 재화등의 공급을 받기로 하는 계약(이하 “간접할부계약”이라 한다)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«선불식 할부계약» : LegalTerm .installmentSales :=
  ⟨"선불식 할부계약", "제2조제2호", "“선불식 할부계약”이란 계약의 명칭ㆍ형식이 어떠하든 소비자가 사업자로부터 다음 각 목의 어느 하나에 해당하는 재화등의 대금을 2개월 이상의 기간에 걸쳐 2회 이상 나누어 지급하고 재화등의 공급은 대금의 전부 또는 일부를 지급한 후에 받기로 하는 계약을 말한다.\n가. 장례 또는 혼례를 위한 용역(제공시기가 확정된 경우는 제외한다) 및 이에 부수한 재화\n나. 가목에 준하는 소비자피해가 발생하는 재화등으로서 소비자의 피해를 방지하기 위하여 대통령령으로 정하는 재화등"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«할부거래» : LegalTerm .installmentSales :=
  ⟨"할부거래", "제2조제3호", "“할부거래”란 할부계약에 의한 거래를 말하며, “할부거래업자”란 할부계약에 의한 재화등의 공급을 업으로 하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«할부거래업자» : LegalTerm .installmentSales :=
  ⟨"할부거래업자", "제2조제3호", "“할부거래”란 할부계약에 의한 거래를 말하며, “할부거래업자”란 할부계약에 의한 재화등의 공급을 업으로 하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«선불식 할부거래» : LegalTerm .installmentSales :=
  ⟨"선불식 할부거래", "제2조제4호", "“선불식 할부거래”란 선불식 할부계약에 의한 거래를 말하며, “선불식 할부거래업자”란 선불식 할부계약에 의한 재화등의 공급을 업으로 하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«선불식 할부거래업자» : LegalTerm .installmentSales :=
  ⟨"선불식 할부거래업자", "제2조제4호", "“선불식 할부거래”란 선불식 할부계약에 의한 거래를 말하며, “선불식 할부거래업자”란 선불식 할부계약에 의한 재화등의 공급을 업으로 하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«소비자» : LegalTerm .installmentSales :=
  ⟨"소비자", "제2조제5호", "“소비자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 할부계약 또는 선불식 할부계약에 의하여 제공되는 재화등을 소비생활을 위하여 사용하거나 이용하는 자\n나. 가목 외의 자로서 사실상 가목의 자와 동일한 지위 및 거래조건으로 거래하는 자 등 대통령령으로 정하는 자"⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«선수금» : LegalTerm .installmentSales :=
  ⟨"선수금", "제2조제5호의2", "“선수금”이란 선불식 할부거래업자가 선불식 할부계약과 관련되는 재화등을 공급하기 전에 미리 그 대금으로서 소비자로부터 수령하는 금액을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«신용제공자» : LegalTerm .installmentSales :=
  ⟨"신용제공자", "제2조제6호", "“신용제공자”란 소비자ㆍ할부거래업자와의 약정에 따라 재화등의 대금에 충당하기 위하여 신용을 제공하는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«지배주주» : LegalTerm .installmentSales :=
  ⟨"지배주주", "제2조제7호", "“지배주주”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 대통령령으로 정하는 특수관계인(이하 “특수관계인”이라 한다)과 함께 소유하고 있는 주식 또는 출자액의 합계가 해당 법인의 발행주식총수 또는 출자총액의 100분의 30 이상인 경우로서 그 합계가 가장 많은 주주 또는 출자자\n나. 해당 법인의 경영을 사실상 지배하는 자. 이 경우 사실상 지배의 구체적인 내용은 대통령령으로 정한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«선불식 할부계약의 이전» : LegalTerm .installmentSales :=
  ⟨"선불식 할부계약의 이전", "제2조제8호", "“선불식 할부계약의 이전”이란 명칭ㆍ형식이 어떠하든 선불식 할부거래업자가 합병, 분할 또는 사업의 전부 양도 이외의 방식으로 소비자와 체결한 선불식 할부계약에 대한 권리ㆍ의무를 다른 선불식 할부거래업자에게 이전(移轉)하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«모집인» : LegalTerm .installmentSales :=
  ⟨"모집인", "제2조제9호", "“모집인”이란 선불식 할부거래업자를 위하여 선불식 할부계약의 체결을 중개(仲介)하는 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«신용공여» : LegalTerm .installmentSales :=
  ⟨"신용공여", "제2조제10호", "“신용공여”란 금전ㆍ증권 등 경제적 가치가 있는 재산의 대여, 채무이행의 보증, 자금지원적 성격의 유가증권의 매입, 그 밖에 거래상의 신용위험을 수반하는 직접적ㆍ간접적 거래로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .installmentSales :=
  ⟨"공제조합", "제28조제1항", .optional, "선불식 할부거래업자는 제27조제1항제4호에 따른 공제사업을 운영하기 위하여 공정거래위원회의 인가를 받아 공제조합을 설립할 수 있다."⟩

/-- 제34조의2제4항. 정의 선언. -/
def «정의».«재적임원» : LegalTerm .installmentSales :=
  ⟨"재적임원", "제34조의2제4항", "제3항 본문에서 “재적임원”이란 「독점규제 및 공정거래에 관한 법률」 제2조제6호가목부터 라목까지의 자로서 등기부에 등재된 자와 이에 준하여 정관 또는 등기부에 업무집행의 책임이 있는 자로 기재된 자로서 대통령령으로 정하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조. 시ㆍ도지사가 선불식 할부거래업자 등록을 직권으로 말소할 수 있는 사유. -/
abbrev mayCancel (registered bankrupt reportedClosure unableInPractice : Prop) : Prop :=
  registered ∧ (bankrupt ∨ reportedClosure ∨ unableInPractice)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2호. ‘선불식 할부계약’의 정의 중 ‘2개월 이상’. -/
abbrev bound2i2 (months : Nat) : Prop :=
  months ≥ 2

/-- 제2조제2호. ‘선불식 할부계약’의 정의 중 ‘2회 이상’. -/
abbrev bound2i2n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제8조제2항. 청약의 철회 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제2항. 청약의 철회 효과 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 할부거래업자의 할부계약 해제 중 ‘14일 이상’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≥ 14

/-- 제12조제2항. 할부거래업자 등의 손해배상 청구금액의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 소비자의 기한의 이익 상실 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항제1호. 소비자의 기한의 이익 상실 중 ‘2회 이상’. -/
abbrev bound13p1i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제16조제1항. 소비자의 항변권 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제5항. 소비자의 항변권 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항제2호. 영업의 등록 등 중 ‘15억원 이상’(원 단위). -/
abbrev amount18p1i2 (won : Nat) : Prop :=
  won ≥ 1500000000

/-- 제18조제4항. 영업의 등록 등 중 ‘7일 이내’. -/
abbrev bound18p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조의2제1항. 회계감사 보고서의 작성ㆍ제출 및 공개 중 ‘3개월 이내’. -/
abbrev bound18s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제19조. 자본금 중 ‘15억원 이상’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≥ 1500000000

/-- 제20조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제1항. 지위의 승계 중 ‘15일 이내’. -/
abbrev bound22p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제22조제2항. 지위의 승계 중 ‘14일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제22조제4항. 지위의 승계 중 ‘7일 이내’. -/
abbrev bound22p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제22조의2제1항. 선불식 할부계약의 이전 중 ‘14일 이내’. -/
abbrev bound22s2p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제22조의2제2항. 선불식 할부계약의 이전 중 ‘30일 이내’. -/
abbrev bound22s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조의2제2항. 선불식 할부계약의 이전 중 ‘7일 이내’. -/
abbrev bound22s2p2n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제22조의2제2항제2호. 선불식 할부계약의 이전 중 ‘7일 이내’. -/
abbrev bound22s2p2i2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제22조의2제7항. 선불식 할부계약의 이전 중 ‘2개월 이내’. -/
abbrev bound22s2p7 (months : Nat) : Prop :=
  months ≤ 2

/-- 제22조의2제8항. 선불식 할부계약의 이전 중 ‘5일 이내’. -/
abbrev bound22s2p8 (days : Nat) : Prop :=
  days ≤ 5

/-- 제23조제4항. 계약체결 전의 정보 제공 및 계약체결에 따른 계약서 발급 중 ‘30일 이내’. -/
abbrev bound23p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제3항. 소비자의 선불식 할부계약 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조. 선불식 할부거래업자의 선불식 할부계약 해제 중 ‘14일 이상’. -/
abbrev bound26 (days : Nat) : Prop :=
  days ≥ 14

/-- 제27조제1항. 소비자피해보상보험계약등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제4항. 소비자피해보상보험계약등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제7항. 소비자피해보상보험계약등 중 ‘7일 이내’. -/
abbrev bound27p7 (days : Nat) : Prop :=
  days ≤ 7

/-- 제27조제8항. 소비자피해보상보험계약등 중 ‘30일 이내’. -/
abbrev bound27p8 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조의4제2항. 선불식 할부거래 정보시스템의 구축ㆍ운영 등 중 각 호의 결합(모두). -/
abbrev allItems27s4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제27조의4제3항. 선불식 할부거래 정보시스템의 구축ㆍ운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation27s4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조의4제6항. 선불식 할부거래 정보시스템의 구축ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s4p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제4항. 공제조합의 설립 중 ‘200억원 이상’(원 단위). -/
abbrev amount28p4 (won : Nat) : Prop :=
  won ≥ 20000000000

/-- 제31조제4항. 공제조합의 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의2제1항. 설립인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조의2제1항제3호. 설립인가의 취소 등 중 ‘3회 이상’. -/
abbrev bound31s2p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제31조의2제1항제4호. 설립인가의 취소 등 중 ‘1년 이상’. -/
abbrev bound31s2p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제33조제1항. 거래기록 등의 보존 및 열람 중 ‘5년 이내’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제34조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제38조제2항. 위반행위의 시정권고 중 ‘10일 이내’. -/
abbrev bound38p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제39조제1항. 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제2항. 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조의2제4항. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation39s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제40조제1항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제1항. 영업정지 등 중 ‘1년 이내’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제1항제1호. 영업정지 등 중 ‘2회 이상’. -/
abbrev bound40p1i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제40조제2항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제2항제5호. 영업정지 등 중 ‘3회 이상’. -/
abbrev bound40p2i5 (times : Nat) : Prop :=
  times ≥ 3

/-- 제47조의2. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조의3. 벌칙 중 ‘5년 이하’. -/
abbrev bound47s3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조의3. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount47s3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제48조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제48조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound48p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound48p1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount48p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제48조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound48s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조의2. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount48s2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조. 벌칙 중 ‘2년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 2

/-- 제49조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제50조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제51조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount51 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제52조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare52 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제53조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제53조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제53조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item10s2 item10s3 item10s4 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item10s3 ∨ item10s4 ∨ item11 ∨ item12

/-- 제53조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제53조제3항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount53p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제53조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11

/-- 제53조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount53p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제53조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p5 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제53조제5항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount53p5 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제53조제6항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount53p6 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.InstallmentSales
