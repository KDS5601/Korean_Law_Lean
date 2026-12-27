import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 물의 재이용 촉진 및 지원에 관한 법률 -/

namespace KoreanLaw.WaterReuse

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«물의 재이용» : LegalTerm .waterReuse :=
  ⟨"물의 재이용", "제2조제1호", "“물의 재이용”이란 빗물, 오수(汚水), 하수처리수, 폐수처리수 및 온배수를 물 재이용시설을 이용하여 처리하고, 그 처리된 물(이하 “처리수”라 한다)을 생활, 공업, 농업, 조경, 하천 유지 등의 용도로 이용하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«물 재이용시설» : LegalTerm .waterReuse :=
  ⟨"물 재이용시설", "제2조제2호", "“물 재이용시설”이란 빗물이용시설, 중수도, 하ㆍ폐수처리수 재이용시설 및 온배수 재이용시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«빗물이용시설» : LegalTerm .waterReuse :=
  ⟨"빗물이용시설", "제2조제3호", "“빗물이용시설”이란 건축물의 지붕면 등에 내린 빗물을 모아 이용할 수 있도록 처리하는 시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«중수도» : LegalTerm .waterReuse :=
  ⟨"중수도", "제2조제4호", "“중수도”란 개별 시설물이나 개발사업 등으로 조성되는 지역에서 발생하는 오수를 공공하수도로 배출하지 아니하고 재이용할 수 있도록 개별적 또는 지역적으로 처리하는 시설을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«하수처리수» : LegalTerm .waterReuse :=
  ⟨"하수처리수", "제2조제5호", "“하수처리수”란 「하수도법」 제2조제9호에 따른 공공하수처리시설에서 처리된 물을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«폐수처리수» : LegalTerm .waterReuse :=
  ⟨"폐수처리수", "제2조제6호", "“폐수처리수”란 「물환경보전법」 제2조제17호에 따른 공공폐수처리시설에서 처리된 물을 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«온배수» : LegalTerm .waterReuse :=
  ⟨"온배수", "제2조제6호의2", "“온배수”란 취수한 해수를 발전소(원자력발전소는 제외한다)의 발전과정 또는 공장(「산업집적활성화 및 공장설립에 관한 법률」 제2조제1호에 따른 공장을 말한다) 내 생산공정에서 발생한 폐열을 흡수하는 냉각수로 사용하여 수온이 상승된 상태로 방출되는 배출수를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«하ㆍ폐수처리수 재이용시설» : LegalTerm .waterReuse :=
  ⟨"하ㆍ폐수처리수 재이용시설", "제2조제7호", "“하ㆍ폐수처리수 재이용시설”이란 하수처리수 또는 폐수처리수를 재이용할 수 있도록 처리하는 시설 및 그 부속시설, 공급관로(管路)를 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«온배수 재이용시설» : LegalTerm .waterReuse :=
  ⟨"온배수 재이용시설", "제2조제7호의2", "“온배수 재이용시설”이란 온배수를 재이용할 수 있도록 처리하는 시설 및 그 부속시설, 공급관로를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«하ㆍ폐수처리수 재이용사업» : LegalTerm .waterReuse :=
  ⟨"하ㆍ폐수처리수 재이용사업", "제2조제8호", "“하ㆍ폐수처리수 재이용사업”이란 하ㆍ폐수처리수 재이용시설을 이용하여 하수처리수나 폐수처리수를 재이용할 수 있도록 처리하고, 처리된 물(이하 “하ㆍ폐수처리수 재처리수”라 한다)을 공급하는 사업(제10조에 따라 공공하수도관리청이 하ㆍ폐수처리수 재처리수를 공급하는 경우는 제외한다)을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«온배수 재이용사업» : LegalTerm .waterReuse :=
  ⟨"온배수 재이용사업", "제2조제9호", "“온배수 재이용사업”이란 온배수 재이용시설을 이용하여 온배수를 재이용할 수 있도록 처리하고, 처리된 물(이하 “온배수 재처리수”라 한다)을 공급하는 사업을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«하ㆍ폐수처리수 재이용시설등 설계ㆍ시공업» : LegalTerm .waterReuse :=
  ⟨"하ㆍ폐수처리수 재이용시설등 설계ㆍ시공업", "제2조제10호", "“하ㆍ폐수처리수 재이용시설등 설계ㆍ시공업”이란 하ㆍ폐수처리수 재이용시설 및 온배수 재이용시설을 설계ㆍ시공하는 영업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제3항. 제2항 신고 수령일부터 수리 여부 통지 기한. -/
abbrev notification (received notified : Prop) (days : Nat) : Prop :=
  received → notified ∧ days ≤ 5

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 물 재이용 기본계획의 수립 중 ‘10년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 10

/-- 제5조제5항. 물 재이용 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제5항. 물 재이용 관리계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p5 (years : Nat) : Prop :=
  years = 5

/-- 제8조제3항. 빗물이용시설의 설치ㆍ관리 중 ‘5일 이내’. -/
abbrev bound8p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제9조제1항. 중수도의 설치ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제9조제2항. 중수도의 설치ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제4항. 중수도의 설치ㆍ관리 중 ‘10일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제4항. 공공하수도관리청의 하ㆍ폐수처리수 재처리수 공급 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의2제4항. 국가의 하ㆍ폐수처리수 재이용시설 설치 및 운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 다른 법률에 따른 허가 등의 의제 중 ‘30일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조. 인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제2항. 하ㆍ폐수처리수 재이용시설등 설계ㆍ시공업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제4호. 하ㆍ폐수처리수 재이용시설등 설계ㆍ시공업자의 준수사항 중 ‘5년 이상’. -/
abbrev bound19i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제20조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound20p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조. 벌칙 중 ‘2년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제28조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제28조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p3 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제28조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount28p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제28조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount28p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.WaterReuse
