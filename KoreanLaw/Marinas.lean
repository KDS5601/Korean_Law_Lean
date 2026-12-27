import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 마리나항만의 조성 및 관리 등에 관한 법률 -/

namespace KoreanLaw.Marinas

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«마리나항만» : LegalTerm .marinas :=
  ⟨"마리나항만", "제2조제1호", "“마리나항만”이란 마리나선박의 출입 및 보관, 사람의 승선과 하선 등을 위한 시설과 이를 이용하는 자에게 편의를 제공하기 위한 서비스시설이 갖추어진 곳으로서 제10조에 따라 지정ㆍ고시한 마리나항만구역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«마리나항만시설» : LegalTerm .marinas :=
  ⟨"마리나항만시설", "제2조제2호", "“마리나항만시설”이란 마리나선박의 정박시설 또는 계류장 등 마리나선박의 출입 및 보관, 사람의 승선과 하선 등을 위한 기반시설과 제조시설, 이를 이용하는 자에게 편의를 제공하기 위한 서비스시설 및 주거시설(「하천법」이 적용되거나 준용되는 하천구역을 제외한 마리나항만구역의 주거시설을 말한다)로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«마리나선박» : LegalTerm .marinas :=
  ⟨"마리나선박", "제2조제3호", "“마리나선박”이란 유람, 스포츠 또는 여가용으로 제공 및 이용하는 선박(보트 및 요트를 포함한다)으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«마리나산업단지» : LegalTerm .marinas :=
  ⟨"마리나산업단지", "제2조제4호", "“마리나산업단지”란 마리나항만시설 또는 마리나선박 등 관련 산업 및 기술의 연구ㆍ개발 등 마리나항만 관련 상품의 개발ㆍ제작과 전문인력 양성 등을 통하여 관련 산업을 효율적으로 진흥하기 위하여 조성하는 것으로서 「산업입지 및 개발에 관한 법률」에 따른 국가산업단지, 일반산업단지, 도시첨단산업단지 및 농공단지를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«마리나업» : LegalTerm .marinas :=
  ⟨"마리나업", "제2조제5호", "“마리나업”이란 마리나선박을 대여 또는 정비하거나, 마리나선박의 보관ㆍ계류에 필요한 시설을 제공하거나, 그 밖에 마리나선박 등의 이용자에게 물품이나 서비스를 공급하는 업을 말한다."⟩

/-- 제32조의3제1항. 설치 선언. -/
def «설치».«한국마리나협회» : Institution .marinas :=
  ⟨"한국마리나협회", "제32조의3제1항", .optional, "마리나항만 및 마리나업 관련자는 마리나 관련 산업의 건전한 발전을 위하여 해양수산부장관의 승인을 받아 한국마리나협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 기본계획의 수립 등. 10년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 10 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기본계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 10

/-- 제4조제3항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제4조제4항. 기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제1항. 기본계획의 변경 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 사업계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제9조제1항. 사업시행자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제9조제3항. 사업시행자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제3항제2호. 사업시행자의 지정 등 중 ‘1년 이내’. -/
abbrev bound9p3i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조제1항. 마리나항만구역 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항제2호. 마리나항만구역 지정의 해제 중 ‘1년 이내’. -/
abbrev bound11p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제2항. 실시계획의 수립 및 승인 등 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제13조제4항. 실시계획의 수립 및 승인 등 중 ‘14일 이상’. -/
abbrev bound13p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제13조제5항. 실시계획의 수립 및 승인 등 중 ‘2년 이내’. -/
abbrev bound13p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조제1항. 토지 등의 수용ㆍ사용 중 ‘3분의 2 이상’. -/
abbrev ratio17p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제17조제1항. 토지 등의 수용ㆍ사용 중 ‘2분의 1 이상’. -/
abbrev ratio17p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제26조제6항. 마리나항만시설의 사용 및 사용료 등 중 ‘14일 이내’. -/
abbrev bound26p6 (days : Nat) : Prop :=
  days ≤ 14

/-- 제27조. 행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제28조제1항. 원상회복 등 중 ‘3개월 이내’. -/
abbrev bound28p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제28조제1항. 원상회복 등 중 ‘1년 이내’. -/
abbrev bound28p1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조의2제4항. 마리나업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조의3제2항. 마리나업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조의3제4항. 마리나업의 승계 등 중 ‘14일 이내’. -/
abbrev bound28s3p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제28조의4. 휴업 또는 폐업의 신고 중 ‘15일 이내’. -/
abbrev bound28s4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제28조의6. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의7제1항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제28조의7제1항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound28s7p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조의7제1항제2호. 등록취소 등 중 ‘1년 이상’. -/
abbrev bound28s7p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조의9제2항. 분양 및 회원 모집 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의10제4항. 마리나업 전문인력 양성기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s10p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조의10제4항. 마리나업 전문인력 양성기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound28s10p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조의10제4항제4호. 마리나업 전문인력 양성기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound28s10p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조의12제3항. 마리나선박 정비사 자격의 취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s12p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의12제5항. 마리나선박 정비사 자격의 취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s12p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조의12제5항. 마리나선박 정비사 자격의 취득 등 중 ‘3년 이내’. -/
abbrev bound28s12p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 벌칙 중 ‘3년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 3

/-- 제37조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조. 벌칙 중 ‘2년 이하’. -/
abbrev bound38 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조. 벌칙 중 ‘1년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare40 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제41조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제41조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Marinas
