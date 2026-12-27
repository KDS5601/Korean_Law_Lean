import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수소경제 육성 및 수소 안전관리에 관한 법률 -/

namespace KoreanLaw.Hydrogen

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수소경제» : LegalTerm .hydrogen :=
  ⟨"수소경제", "제2조제1호", "“수소경제”란 수소의 생산 및 활용이 국가, 사회 및 국민생활 전반에 근본적 변화를 선도하여 새로운 경제성장을 견인하고 수소를 주요한 에너지원으로 사용하는 경제산업구조를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수소산업» : LegalTerm .hydrogen :=
  ⟨"수소산업", "제2조제2호", "“수소산업”이란 수소의 생산ㆍ저장ㆍ운송ㆍ충전ㆍ판매 및 연료전지, 수소가스터빈 등 수소를 활용하는 장비와 이에 사용되는 제품ㆍ부품ㆍ소재 및 장비의 제조 등 수소와 관련한 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수소전문기업» : LegalTerm .hydrogen :=
  ⟨"수소전문기업", "제2조제3호", "“수소전문기업”이란 수소산업과 관련된 사업(이하 “수소사업”이라 한다)을 영위하는 기업으로서 다음 각 목의 어느 하나에 해당하는 기업을 말한다.\n가. 총매출액 중 수소사업과 관련된 매출액이 차지하는 비중이 대통령령으로 정하는 기준에 해당하는 기업\n나. 총매출액 대비 수소사업 관련 연구개발 등에 대한 투자금액이 차지하는 비중이 대통령령으로 정하는 기준에 해당하는 기업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수소전문투자회사» : LegalTerm .hydrogen :=
  ⟨"수소전문투자회사", "제2조제4호", "“수소전문투자회사”란 제15조에 따라 자산을 운용하여 그 수익을 주주에게 배분하는 것을 목적으로 설립된 회사를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수소특화단지» : LegalTerm .hydrogen :=
  ⟨"수소특화단지", "제2조제5호", "“수소특화단지”란 수소경제 이행을 촉진하기 위하여 제22조에 따라 지정된 지역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«연료전지등» : LegalTerm .hydrogen :=
  ⟨"연료전지등", "제2조제6호", "“연료전지등”이란 수소와 산소의 전기화학적 반응을 통하여 전기 또는 열을 생산하는 설비와 그 부대설비(이하 “연료전지”라 한다) 및 연료의 변환을 통하여 전기 또는 열을 생산하는 설비와 그 부대설비로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«수소연료공급시설» : LegalTerm .hydrogen :=
  ⟨"수소연료공급시설", "제2조제7호", "“수소연료공급시설”이란 수송ㆍ건물ㆍ발전 등의 용도로 사용되는 연료전지, 수소가스터빈 등 수소를 활용하는 장비에 수소를 공급하는 시설로서 기후에너지환경부령으로 정하는 시설을 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«청정수소» : LegalTerm .hydrogen :=
  ⟨"청정수소", "제2조제7호의2", "“청정수소”란 제25조의2에 따라 인증받은 수소 또는 수소화합물로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 무탄소수소: 수소의 생산ㆍ수입 등의 과정에서 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제2조제5호에 따른 온실가스(이하 “온실가스”라 한다)를 배출하지 아니하는 수소\n나. 저탄소수소: 수소의 생산ㆍ수입 등의 과정에서 온실가스를 대통령령으로 정하는 기준 이하로 배출하는 수소\n다. 저탄소수소화합물: 수소의 운송 등을 위하여 생산된 수소화합물로서 생산ㆍ수입 등의 과정에서 온실가스를 대통령령으로 정하는 기준 이하로 배출하는 수소화합물"⟩

/-- 제2조제7호의3. 정의 선언. -/
def «정의».«수소발전» : LegalTerm .hydrogen :=
  ⟨"수소발전", "제2조제7호의3", "“수소발전”이란 수소 또는 수소화합물을 연료로 전기 또는 전기와 열을 생산하는 것을 말한다."⟩

/-- 제2조제7호의4. 정의 선언. -/
def «정의».«수소발전사업자» : LegalTerm .hydrogen :=
  ⟨"수소발전사업자", "제2조제7호의4", "“수소발전사업자”란 「전기사업법」 제2조제4호에 따른 발전사업자 또는 같은 조 제19호에 따른 자가용전기설비를 설치한 자로서 수소발전을 하는 사업자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«수소용품» : LegalTerm .hydrogen :=
  ⟨"수소용품", "제2조제8호", "“수소용품”이란 연료전지와 수소관련 용품으로서 기후에너지환경부령으로 정하는 용품을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«수소연료사용시설» : LegalTerm .hydrogen :=
  ⟨"수소연료사용시설", "제2조제9호", "“수소연료사용시설”이란 연료전지, 수소가스터빈 등을 설치하여 전기 또는 열을 사용하기 위한 시설로서 기후에너지환경부령으로 정하는 시설을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«수소가스터빈» : LegalTerm .hydrogen :=
  ⟨"수소가스터빈", "제2조제10호", "“수소가스터빈”이란 수소 또는 수소를 포함하는 연료를 연소하여 발생하는 열에너지를 운동에너지로 전환하는 원동기를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«수소에너지» : LegalTerm .hydrogen :=
  ⟨"수소에너지", "제2조제11호", "“수소에너지”란 수소의 화학적 에너지를 원료로 이용하거나 수소의 화학 반응을 통하여 생산된 전기 또는 열을 이용하는 에너지를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«수소에너지 설비» : LegalTerm .hydrogen :=
  ⟨"수소에너지 설비", "제2조제12호", "“수소에너지 설비”란 물 또는 그 밖의 연료를 변환시켜 수소를 생산하거나 이용하는 설비로서 연료전지, 수소가스터빈 등 기후에너지환경부령으로 정하는 설비를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«수소경제위원회» : Institution .hydrogen :=
  ⟨"수소경제위원회", "제6조제1항", .required, "수소경제 이행과 관련된 주요 정책 및 계획에 관한 다음 각 호의 사항을 심의하기 위하여 국무총리 소속으로 수소경제위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획의 수립, 시행, 추진실적 점검 및 평가에 관한 사항\n2. 수소경제 이행 관계 법령의 개선 권고에 관한 사항\n3. 관계 중앙행정기관 및 지방자치단체의 수소경제와 관련된 정책 조정ㆍ협력 및 지원에 관한 사항\n4. 수소경제와 관련된 국가 간 협력, 수소산업 생태계 구축, 기업 등의 고충처리에 관한 사항\n5. 다른 법률에서 위원회의 심의를 거치도록 한 사항\n6. 그 밖에 수소경제와 관련하여 위원장이 필요하다고 인정하는 사항"⟩

/-- 제6조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .hydrogen :=
  ⟨"실무위원회", "제6조제4항", .required, "위원회에서 심의ㆍ조정할 사항을 미리 검토하고 대통령령에 따라 위임된 사항을 다루기 위하여 위원회에 실무위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조의2제1항. 수소의 날. -/
abbrev hydrogenDay (month day : Nat) : Prop :=
  month = 11 ∧ day = 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 수소경제 이행 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item6s3 ∧ item7 ∧ item8

/-- 제5조제4항. 수소경제 이행 기본계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 수소경제위원회 중 ‘20명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제6조제5항. 수소경제위원회 중 ‘20명 이내’. -/
abbrev bound6p5 (people : Nat) : Prop :=
  people ≤ 20

/-- 제7조의3제1항. 사업의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s3p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조제1항. 보조ㆍ융자 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 수소전문기업 확인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2항. 자산운용의 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제3항. 자산운용의 방법 중 ‘100분의 30 이내’. -/
abbrev ratio15p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제16조. 수소전문기업 등에 대한 기금의 투자 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제3항. 국유재산ㆍ공유재산의 대부ㆍ사용 등 중 ‘10년 이내’. -/
abbrev bound18p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제18조제3항. 국유재산ㆍ공유재산의 대부ㆍ사용 등 중 ‘10년 이내’. -/
abbrev bound18p3n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제18조제4항. 국유재산ㆍ공유재산의 대부ㆍ사용 등 중 ‘2년 이내’. -/
abbrev bound18p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조제1항. 수소연료공급시설 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제3항. 수소연료공급시설 설치 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제1항. 연료전지 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제2항. 연료전지 설치 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조. 수소특화단지의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제5항. 청정수소의 인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조의2제5항제3호. 청정수소의 인증 등 중 ‘1년 이내’. -/
abbrev bound25s2p5i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조의2제5항제3호. 청정수소의 인증 등 중 ‘1년 이상’. -/
abbrev bound25s2p5i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조의4제4항. 청정수소인증기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s4p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조의6제5항. 수소발전량 구매ㆍ공급 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25s6p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조의7제4항. 입찰시장 관리기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s7p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의9제2항. 수소에너지 설비사업에의 투자권고 및 수소에너지 이용의무화 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s9p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조의13제2항. 수소에너지 설비 및 그 부품의 공용화 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의19제1항. 수소에너지 설비에 대한 사후관리 중 ‘매년’의 주기. -/
abbrev annual25s19p1 (years : Nat) : Prop :=
  years = 1

/-- 제25조의19제3항. 수소에너지 설비에 대한 사후관리 중 ‘1회 이상’. -/
abbrev bound25s19p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제31조의2제1항. 수소의 날 중 ‘매년’의 주기. -/
abbrev annual31s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제33조제5항. 수소산업진흥전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제3항. 수소유통전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제4항. 수소안전전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제2항. 수소용품 제조사업 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제39조. 사업 개시 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제2항. 안전관리자 중 ‘30일 이내’. -/
abbrev bound42p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제42조제2항. 안전관리자 중 ‘30일 이내’. -/
abbrev bound42p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제42조제3항. 안전관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제1항. 상세기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제49조제1항. 허가 및 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제49조제1항. 허가 및 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound49p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제49조제1항제2호. 허가 및 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound49p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제1항제2호. 허가 및 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound49p1i2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제49조제2항. 허가 및 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제3항. 허가 및 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제3항. 허가 및 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound49p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제51조제3항. 보험가입 중 ‘3개월 이내’. -/
abbrev bound51p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제51조제3항. 보험가입 중 ‘3년마다’. -/
abbrev cycle51p3 (years : Nat) : Prop :=
  years = 3

/-- 제52조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제55조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조제2항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제58조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제58조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제58조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound58p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount58p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제59조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제59조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound59p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제59조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제59조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제59조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound59p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제59조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount59p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제59조제3항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound59p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제59조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount59p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제60조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제1항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제60조제2항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제61조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare61 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제62조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제62조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제62조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제62조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount62p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Hydrogen
