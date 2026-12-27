import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역 개발 및 지원에 관한 법률 -/

namespace KoreanLaw.RegionalDevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지역개발계획» : LegalTerm .regionalDevelopment :=
  ⟨"지역개발계획", "제2조제1호", "“지역개발계획”이란 성장 잠재력을 보유한 낙후지역 또는 거점지역 등과 그 인근지역을 종합적ㆍ체계적으로 발전시키기 위하여 제7조에 따라 수립하는 계획을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역개발사업구역» : LegalTerm .regionalDevelopment :=
  ⟨"지역개발사업구역", "제2조제2호", "“지역개발사업구역”이란 지역개발사업을 추진하기 위하여 제11조 및 제16조에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지역개발사업» : LegalTerm .regionalDevelopment :=
  ⟨"지역개발사업", "제2조제3호", "“지역개발사업”이란 지역의 성장 동력을 창출하고 자립적 발전을 도모하기 위하여 제23조에 따라 실시계획을 승인받아 지역개발사업구역에서 시행하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«투자선도지구» : LegalTerm .regionalDevelopment :=
  ⟨"투자선도지구", "제2조제4호", "“투자선도지구”란 지역의 성장거점으로 육성하고 특별히 민간투자를 활성화하기 위하여 제45조에 따라 지정ㆍ고시된 지구를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«낙후지역» : LegalTerm .regionalDevelopment :=
  ⟨"낙후지역", "제2조제5호", "“낙후지역”이란 「지방자치분권 및 균형성장에 관한 특별법」 제2조제9호에 따른 성장촉진지역 및 같은 조 제10호에 따른 특수상황지역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«거점지역» : LegalTerm .regionalDevelopment :=
  ⟨"거점지역", "제2조제6호", "“거점지역”이란 산업ㆍ문화ㆍ관광ㆍ교통ㆍ물류 등의 기능 수행에 필요한 인적ㆍ물적 기반을 갖추고 있어 인근지역과의 관계에서 중심이 되는 지역을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«지역활성화지역» : LegalTerm .regionalDevelopment :=
  ⟨"지역활성화지역", "제2조제7호", "“지역활성화지역”이란 낙후지역 중 개발수준이 다른 지역에 비하여 현저하게 열악하고 낙후도가 심하여 지역의 발전을 위하여 국가 및 지방자치단체의 특별한 배려가 필요한 지역으로서 국토교통부장관이 제67조에 따라 지정한 지역을 말한다."⟩

/-- 제42조제1항. 설치 선언. -/
def «설치».«지역개발조정위원회» : Institution .regionalDevelopment :=
  ⟨"지역개발조정위원회", "제42조제1항", .required, "지역개발사업구역의 지정 등 지역개발사업에 관한 사항을 심의하기 위하여 시ㆍ도에 지역개발조정위원회를 둔다."⟩

/-- 제44조제1항. 설치 선언. -/
def «설치».«지역개발종합지원센터» : Institution .regionalDevelopment :=
  ⟨"지역개발종합지원센터", "제44조제1항", .optional, "시ㆍ도지사는 지역개발사업구역과 투자선도지구에 관한 지역개발 업무를 지원하고, 지역개발조정위원회의 운영을 지원하기 위하여 해당 시ㆍ도에 지역개발종합지원센터를 둘 수 있다."⟩

/-- 제78조. 설치 선언. -/
def «설치».«행정심판위원회» : Institution .regionalDevelopment :=
  ⟨"행정심판위원회", "제78조", .jurisdiction, "이 법에 따라 시행자가 한 처분에 불복하는 자는 「행정심판법」에 따라 행정심판을 제기할 수 있다. 다만, 행정기관이 아닌 시행자가 한 처분에 관하여는 다른 법률에 특별한 규정이 있는 경우 외에는 지정권자가 국토교통부장관인 경우에는 중앙행정심판위원회에서 심리ㆍ재결하며, 지정권자가 시ㆍ도지사인 경우에는 해당 시ㆍ도지사 소속으로 두는 행정심판위원회에서 심리ㆍ재결한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제43조제1항. 지역개발조정위원회 구성. -/
abbrev officers (seats chairs vice : Nat) : Prop :=
  chairs = 1 ∧ vice = 1 ∧ 2 ≤ seats ∧ seats ≤ 20

/-- 제80조. 법정 대상자의 해당 업무와 관련된 경우에 한해 형법 제129조부터 제132조까지의 공무원 의제를 적용한다. -/
abbrev briberyStatus (listedPerson withinListedDuties treatedAsOfficial : Prop)
    (criminalArticle : Nat) : Prop :=
  listedPerson ∧ withinListedDuties ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 지역개발계획의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제5항. 지역개발계획의 승인 중 ‘20일 이내’. -/
abbrev bound8p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제9조. 지역개발계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems9 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제11조제1항. 지역개발사업구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제8항. 지역개발사업구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제3항. 사전협의 등 중 ‘20일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제16조제2항. 지역개발사업구역 지정의 고시 중 ‘14일 이상’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제17조제2항. 행위 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 지역개발사업구역 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항제1호. 지역개발사업구역 지정의 해제 중 ‘2년 이내’. -/
abbrev bound18p2i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조제1항. 시행자의 지정취소 및 대체지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항제1호. 시행자의 지정취소 및 대체지정 등 중 ‘2년 이내’. -/
abbrev bound20p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조제3항. 실시계획의 승인 중 ‘14일 이상’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제24조제3항. 인가ㆍ허가 등의 의제 중 ‘20일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제27조제2항. 토지 등의 수용 등 중 ‘3분의 2 이상’. -/
abbrev ratio27p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제27조제2항. 토지 등의 수용 등 중 ‘2분의 1 이상’. -/
abbrev ratio27p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제33조제1항. 원형지의 공급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제7항. 원형지의 공급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제8항. 원형지의 공급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제3항. 국유지ㆍ공유지의 처분 제한 중 ‘60일 이내’. -/
abbrev bound37p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제43조제1항. 지역개발조정위원회의 구성 등 중 ‘20명 이내’. -/
abbrev bound43p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제45조제7항. 투자선도지구의 지정 등 중 ‘14일 이상’. -/
abbrev bound45p7 (days : Nat) : Prop :=
  days ≥ 14

/-- 제46조제3항. 투자선도지구의 지정 등에 따른 의제 중 ‘20일 이내’. -/
abbrev bound46p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제49조제1항. 주택공급에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제4항. 지역개발통합정보망의 구성ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation57p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제59조제3항. 「대도시권 광역교통 관리에 관한 특별법」 적용 특례 중 ‘30일 이내’. -/
abbrev bound59p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제72조제1항. 다른 법률에 따른 지구 등의 전환 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제72조제5항. 다른 법률에 따른 지구 등의 전환 중 ‘14일 이상’. -/
abbrev bound72p5 (days : Nat) : Prop :=
  days ≥ 14

/-- 제75조제1항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제81조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem81 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제81조. 벌칙 중 ‘3년 이하’. -/
abbrev bound81 (years : Nat) : Prop :=
  years ≤ 3

/-- 제81조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount81 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제82조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare82 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제83조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제83조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount83p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.RegionalDevelopment
