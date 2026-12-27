import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대외무역법 -/

namespace KoreanLaw.ForeignTrade

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«무역» : LegalTerm .foreignTrade :=
  ⟨"무역", "제2조제1호", "“무역”이란 다음 각 목의 어느 하나에 해당하는 것(이하 “물품등”이라 한다)의 수출과 수입을 말한다.\n가. 물품\n나. 대통령령으로 정하는 용역\n다. 대통령령으로 정하는 전자적 형태의 무체물(無體物)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«물품» : LegalTerm .foreignTrade :=
  ⟨"물품", "제2조제2호", "“물품”이란 다음 각 목의 것을 제외한 동산(動産)을 말한다.\n가. 「외국환거래법」에서 정하는 지급수단\n나. 「외국환거래법」에서 정하는 증권\n다. 「외국환거래법」에서 정하는 채권을 화체(化體)한 서류"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«무역거래자» : LegalTerm .foreignTrade :=
  ⟨"무역거래자", "제2조제3호", "“무역거래자”란 수출 또는 수입을 하는 자, 외국의 수입자 또는 수출자에게서 위임을 받은 자 및 수출과 수입을 위임하는 자 등 물품등의 수출행위와 수입행위의 전부 또는 일부를 위임하거나 행하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«정부간 수출계약» : LegalTerm .foreignTrade :=
  ⟨"정부간 수출계약", "제2조제4호", "“정부간 수출계약”이란 외국 정부의 요청이 있을 경우, 제32조의3제1항에 따른 정부간 수출계약 전담기관이 대통령령으로 정하는 절차에 따라 국내 기업을 대신하여 또는 국내 기업과 함께 계약의 당사자가 되어 외국 정부에 물품등(「방위산업 발전 및 지원에 관한 법률」 제2조제1항제1호에 따른 방위산업물자등은 제외한다)을 유상(有償)으로 수출하기 위하여 외국 정부와 체결하는 수출계약을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«통상조약 등» : LegalTerm .foreignTrade :=
  ⟨"통상조약 등", "제2조제5호", "“통상조약 등”이란 「통상환경변화 대응 및 지원 등에 관한 법률」 제2조제1호에 따른 통상조약 등을 말한다."⟩

/-- 제8조제4항. 설치 선언. -/
def «설치».«해외진출지원센터» : Institution .foreignTrade :=
  ⟨"해외진출지원센터", "제8조제4항", .required, "산업통상부장관은 기업의 해외 진출과 관련된 상담ㆍ안내ㆍ홍보ㆍ조사와 그 밖에 기업의 해외 진출에 대한 지원 업무를 종합적으로 수행하기 위하여 「대한무역투자진흥공사법」에 따른 대한무역투자진흥공사에 해외진출지원센터를 둔다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«무역안보관리원» : Institution .foreignTrade :=
  ⟨"무역안보관리원", "제25조제1항", .required, "전략물자 수출입관리 업무를 효율적으로 지원하기 위하여 무역안보관리원을 설립한다."⟩

/-- 제32조의3제1항. 정의 선언. -/
def «정의».«정부간 수출계약 전담기관» : LegalTerm .foreignTrade :=
  ⟨"정부간 수출계약 전담기관", "제32조의3제1항", "제2조제4호의 “정부간 수출계약 전담기관”이란 「대한무역투자진흥공사법」에 따른 대한무역투자진흥공사(이하 “전담기관”이라 한다)를 말한다."⟩

/-- 제32조의4제1항. 설치 선언. -/
def «설치».«정부간 수출계약 심의위원회» : Institution .foreignTrade :=
  ⟨"정부간 수출계약 심의위원회", "제32조의4제1항", .required, "정부간 수출계약의 체결, 변경, 해지 등 대통령령으로 정하는 사항을 심의ㆍ의결하기 위하여 전담기관에 정부간 수출계약 심의위원회(이하 이 절에서 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제3항. 원료·기재 수입자 및 위탁자의 대응 외화획득과 제17조 산업통상부장관 승인 예외. -/
abbrev foreignExchange (importer principal approval earnings : Prop) : Prop :=
  (importer ∨ principal) ∧ ¬approval → earnings

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 무역의 진흥을 위한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조. 무역에 관한 제한 등 특별 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제7조제1항. 통상진흥 시책의 수립 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 통상진흥 시책의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조제4항. 통상진흥 시책의 수립 중 ‘매년’의 주기. -/
abbrev annual7p4 (years : Nat) : Prop :=
  years = 1

/-- 제8조의3제5항. 통상조약 등 활용 및 통상환경대응 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 수출입의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제19조의2. 수출허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조의3. 상황허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제19조의7제1항. 허가 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의2제2항. 자가판정 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의2제2항. 자율준수무역거래자 등급 조정 및 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제30조제1항. 전략물자등의 수출입 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제30조제1항. 전략물자등의 수출입 제한 등 중 ‘3년 이내’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조제1항. 플랜트수출의 촉진 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조의4제2항. 정부간 수출계약 심의위원회 중 ‘7명 이상 15명 이내’. -/
abbrev bound32s4p2 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제33조제4항. 수출입 물품등의 원산지의 표시 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조의2제2항. 원산지의 표시 위반에 대한 시정명령 등 중 ‘3억원 이하’(원 단위). -/
abbrev amount33s2p2 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제34조제5항. 원산지 판정 등 중 ‘30일 이내’. -/
abbrev bound34p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조제6항. 원산지 판정 등 중 ‘150일 이내’. -/
abbrev bound34p6 (days : Nat) : Prop :=
  days ≤ 150

/-- 제39조제8항. 수입수량 제한조치 중 ‘2년 미만’. -/
abbrev bound39p8 (years : Nat) : Prop :=
  years < 2

/-- 제39조제8항. 수입수량 제한조치 중 ‘180일 이내’. -/
abbrev bound39p8n2 (days : Nat) : Prop :=
  days ≤ 180

/-- 제39조제8항제2호. 수입수량 제한조치 중 ‘2회 이내’. -/
abbrev bound39p8i2 (times : Nat) : Prop :=
  times ≤ 2

/-- 제46조제1항. 조정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조. 교육명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제53조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound53p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제53조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item1s2 item2 item3 item3s2 item4 item5 item5s2 item5s3 item5s4 item5s5 item6 item7 item7s2 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item5s5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item9 ∨ item10

/-- 제53조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound53p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제53조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조의2. 벌칙 중 ‘5년 이하’. -/
abbrev bound53s2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제53조의2. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount53s2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제54조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제54조. 벌칙 중 ‘3년 이하’. -/
abbrev bound54 (years : Nat) : Prop :=
  years ≤ 3

/-- 제54조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제56조. 과실범 중 ‘2천만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제57조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare57 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제59조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제59조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제59조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p2 (item1 item1s2 item1s3 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item3 ∨ item4

/-- 제59조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount59p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ForeignTrade
