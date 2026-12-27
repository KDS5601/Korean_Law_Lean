import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 역세권의 개발 및 이용에 관한 법률 -/

namespace KoreanLaw.StationAreas

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«역세권» : LegalTerm .stationAreas :=
  ⟨"역세권", "제2조제1호", "“역세권”이란 「철도의 건설 및 철도시설 유지관리에 관한 법률」, 「철도산업발전 기본법」 및 「도시철도법」에 따라 건설ㆍ운영되는 철도역과 인근의 다음 각 목의 철도시설(이하 “철도역 등 철도시설”이라 한다) 및 그 주변지역 중 국토교통부장관이 필요하다고 인정하여 지정한 지역을 말한다.\n가. 철도운영을 위한 건축물ㆍ건축설비\n나. 철도차량 및 선로를 보수ㆍ정비하기 위한 선로보수기지, 차량정비기지, 차량유치시설\n다. 철도역 등 철도시설의 개발에 따라 설치ㆍ이전ㆍ폐지가 필요한 철도의 선로 및 선로에 부대되는 시설"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«역세권개발사업» : LegalTerm .stationAreas :=
  ⟨"역세권개발사업", "제2조제2호", "“역세권개발사업”이란 역세권개발구역에서 철도역 등 철도시설 및 주거ㆍ교육ㆍ보건ㆍ복지ㆍ관광ㆍ문화ㆍ상업ㆍ체육 등의 기능을 가지는 단지조성 및 시설설치를 위하여 시행하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«역세권개발구역» : LegalTerm .stationAreas :=
  ⟨"역세권개발구역", "제2조제3호", "“역세권개발구역”이란 역세권개발사업을 시행하기 위하여 제4조 및 제9조에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제7조의2제1항. 설치 선언. -/
def «설치».«사업협의회» : Institution .stationAreas :=
  ⟨"사업협의회", "제7조의2제1항", .optional, "지정권자는 다음 각 호의 사항에 관한 협의 또는 자문을 위하여 사업협의회를 구성ㆍ운영할 수 있다.\n1. 사업계획의 수립 및 시행을 위하여 필요한 사항\n2. 지역주민의 의견조정을 위하여 필요한 사항\n3. 그 밖에 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조제3항. 제2항 후단의 협의요청 수령일부터 관계 중앙행정기관의 조치기한. -/
abbrev consultation (requested acted : Prop) (days : Nat) : Prop :=
  requested → acted ∧ days ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 개발구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조제3항. 개발구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조의2제2항. 사업협의회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조의2제2항. 사업협의회의 구성 중 ‘15인 이내’. -/
abbrev bound7s2p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제7조의2제3항. 사업협의회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 개발구역 지정의 고시 등 중 ‘14일 이상’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≥ 14

/-- 제10조제1항. 개발구역 지정의 해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항제1호. 개발구역 지정의 해제 등 중 ‘2년 이내’. -/
abbrev bound10p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조제1항제2호. 개발구역 지정의 해제 등 중 ‘2년 이내’. -/
abbrev bound10p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조제1항제3호. 개발구역 지정의 해제 등 중 ‘1년 이내’. -/
abbrev bound10p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조제2항. 사업시행자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제2항제1호. 사업시행자의 지정 등 중 ‘2년 이내’. -/
abbrev bound12p2i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조제2항제2호. 사업시행자의 지정 등 중 ‘1년 이내’. -/
abbrev bound12p2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제2항. 실시계획의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제13조제4항. 실시계획의 승인 등 중 ‘14일 이상’. -/
abbrev bound13p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제17조제1항. 역세권개발사업의 시행 방식 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 역세권개발사업의 시행 방식 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 역세권개발사업의 시행 방식 중 ‘3분의 2 이상’. -/
abbrev ratio17p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제17조제2항. 역세권개발사업의 시행 방식 중 ‘2분의 1 이상’. -/
abbrev ratio17p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제17조제2항제1호. 역세권개발사업의 시행 방식 중 ‘100분의 50 미만’. -/
abbrev ratio17p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제17조제2항제2호. 역세권개발사업의 시행 방식 중 ‘100분의 50 이상’. -/
abbrev ratio17p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제24조제3항. 국유지ㆍ공유지의 처분제한 등 중 ‘30일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제1항. 채권의 발행 중 ‘100분의 50 미만’. -/
abbrev ratio28p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제29조제1항. 채권의 매입 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조. 벌칙 중 ‘3년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제36조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조. 벌칙 중 ‘2년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제37조. 벌칙 중 ‘1년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제39조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제39조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.StationAreas
