import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지하수법 -/

namespace KoreanLaw.Groundwater

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지하수» : LegalTerm .groundwater :=
  ⟨"지하수", "제2조제1호", "“지하수”란 지하의 지층(地層)이나 암석 사이의 빈틈을 채우고 있거나 흐르는 물을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«유출지하수» : LegalTerm .groundwater :=
  ⟨"유출지하수", "제2조제1호의2", "“유출지하수”란 지하시설물 또는 건축물의 공사 등 인위적인 행위로 인하여 자연히 흘러나오는 지하수를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지하수영향조사» : LegalTerm .groundwater :=
  ⟨"지하수영향조사", "제2조제2호", "“지하수영향조사”란 지하수의 개발ㆍ이용이 주변지역에 미치는 영향을 분석ㆍ예측하는 조사를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지하수보전구역» : LegalTerm .groundwater :=
  ⟨"지하수보전구역", "제2조제3호", "“지하수보전구역”이란 지하수의 수량(水量)이나 수질을 보전하기 위하여 필요한 구역으로서 제12조에 따라 지정된 구역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지하수개발ㆍ이용시공업» : LegalTerm .groundwater :=
  ⟨"지하수개발ㆍ이용시공업", "제2조제4호", "“지하수개발ㆍ이용시공업”이란 지하수개발ㆍ이용을 위한 시설(이하 “지하수개발ㆍ이용시설”이라 한다)을 시공하는 사업을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«유출지하수 이용시설» : LegalTerm .groundwater :=
  ⟨"유출지하수 이용시설", "제2조제4호의2", "“유출지하수 이용시설”이란 유출지하수를 이용할 수 있도록 처리하는 시설을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지하수정화업» : LegalTerm .groundwater :=
  ⟨"지하수정화업", "제2조제5호", "“지하수정화업”이란 지하수에 들어있는 오염물질을 제거ㆍ분해 또는 희석하여 지하수의 수질을 개선하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«원상복구» : LegalTerm .groundwater :=
  ⟨"원상복구", "제2조제6호", "“원상복구”란 원상복구 대상인 시설 또는 토지에 오염물질의 유입을 막고 사람의 보건 및 안전에 위험을 주지 아니하도록 해당 시설을 해체하거나 해당 토지를 적절하게 되메우는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«지하수열» : LegalTerm .groundwater :=
  ⟨"지하수열", "제2조제7호", "“지하수열”이란 지하수의 온도 특성을 이용하여 냉난방 등으로 다양하게 활용이 가능한 열에너지를 말한다."⟩

/-- 제5조의3제1항. 설치 선언. -/
def «설치».«국가지하수정보센터» : Institution .groundwater :=
  ⟨"국가지하수정보센터", "제5조의3제1항", .optional, "기후에너지환경부장관은 제5조의2에 따른 지하수정보체계의 구축ㆍ운영을 위하여 국가지하수정보센터(이하 “지하수센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 지하수의 조사 중 ‘10년마다’. -/
abbrev cycle5p2 (years : Nat) : Prop :=
  years = 10

/-- 제6조제2항. 지하수관리기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p2 (years : Nat) : Prop :=
  years = 5

/-- 제7조제3항. 지하수개발ㆍ이용의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제1항. 지하수개발ㆍ이용의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조의2. 신고의 효력 상실 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의2제2호. 신고의 효력 상실 중 ‘3개월 이내’. -/
abbrev bound8s2i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조의2제2호. 신고의 효력 상실 중 ‘3개월 이상’. -/
abbrev bound8s2i2n2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제9조의2제5항. 유출지하수의 이용 등 중 ‘매년’의 주기. -/
abbrev annual9s2p5 (years : Nat) : Prop :=
  years = 1

/-- 제9조의4제1항. 지하수에 영향을 미치는 굴착행위의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조의6제1항. 지하수자원확보시설의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9

/-- 제10조제1항제4호. 허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound10p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조제1항제4호. 허가의 취소 등 중 ‘3개월 이상’. -/
abbrev bound10p1i4n2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제11조제1항. 권리ㆍ의무의 승계 등 중 ‘30일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제2항. 권리ㆍ의무의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제2항. 권리ㆍ의무의 승계 등 중 ‘30일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 지하수보전구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제12조제7항. 지하수보전구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 지하수보전구역에서의 행위 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 원상복구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제15조제3항. 원상복구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제4항. 원상복구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의2제1항. 지하수오염유발시설의 오염방지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 출입조사 등 중 ‘1개월 이내’. -/
abbrev bound21p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제21조제2항. 출입조사 등 중 ‘1개월 이내’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제23조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조제1항. 지하수개발ㆍ이용시공업의 양도ㆍ양수 중 ‘1개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제24조제2항. 지하수개발ㆍ이용시공업의 양도ㆍ양수 중 ‘3개월 이내’. -/
abbrev bound24p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조제4항. 지하수개발ㆍ이용시공업의 양도ㆍ양수 중 ‘7일 이내’. -/
abbrev bound24p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제25조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제25조제1항제4호. 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound25p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제1항제6호. 등록의 취소 등 중 ‘2년 이상’. -/
abbrev bound25p1i6 (years : Nat) : Prop :=
  years ≥ 2

/-- 제26조의2제3항. 사업자단체의 설립 중 ‘10인 이상’. -/
abbrev bound26s2p3 (people : Nat) : Prop :=
  people ≥ 10

/-- 제28조. 지하수영향조사기관의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제1항. 지하수영향조사기관의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제29조제1항제4호. 지하수영향조사기관의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound29p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조의2제6항. 지하수관리특별회계의 설치 등 중 ‘매년’의 주기. -/
abbrev annual30s2p6 (years : Nat) : Prop :=
  years = 1

/-- 제30조의3제2항. 지하수이용부담금의 부과ㆍ징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조의4제1항. 지하수이용부담금에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound30s4p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조의4제2항. 지하수이용부담금에 대한 이의신청 특례 중 ‘15일 이내’. -/
abbrev bound30s4p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제30조의5제1항. 지하수이용부담금의 징수유예와 분할납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의5제3항. 지하수이용부담금의 징수유예와 분할납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제33조제2항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제1항. 보고ㆍ조사 등 중 ‘1개월 이내’. -/
abbrev bound34p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제34조의3제1항. 영업실적 등의 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의3제1항. 영업실적 등의 보고 중 ‘2년마다’. -/
abbrev cycle34s3p1 (years : Nat) : Prop :=
  years = 2

/-- 제35조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제37조. 벌칙 중 ‘3년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 3

/-- 제37조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound37s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제37조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount37s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제37조의3. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s3 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제37조의3. 벌칙 중 ‘1년 이하’. -/
abbrev bound37s3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조의3. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37s3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제39조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제39조. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제40조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제40조. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제40조의2. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의2. 과태료 중 ‘30만원 이하’(원 단위). -/
abbrev amount40s2 (won : Nat) : Prop :=
  won ≤ 300000

end KoreanLaw.Groundwater
