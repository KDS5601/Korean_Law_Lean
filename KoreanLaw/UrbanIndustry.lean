import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도시 공업지역의 관리 및 활성화에 관한 특별법 -/

namespace KoreanLaw.UrbanIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«공업지역» : LegalTerm .urbanIndustry :=
  ⟨"공업지역", "제2조제1항제1호", "“공업지역”이란 제6조에 따라 공업지역기본계획을 수립하는 대상지역으로서, 「국토의 계획 및 이용에 관한 법률」 제30조에 따라 도시ㆍ군관리계획으로 결정된 도시지역 중 같은 법 제36조제1항제1호다목에 따른 공업지역(「산업입지 및 개발에 관한 법률」 제2조제8호에 따른 산업단지 등 대통령령으로 정하는 다른 법률에 따른 개발사업 대상지역으로 결정된 공업지역 및 「항만법」 제2조제4호에 따른 항만구역은 제외한다)을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«공업지역 관리 및 활성화» : LegalTerm .urbanIndustry :=
  ⟨"공업지역 관리 및 활성화", "제2조제1항제2호", "“공업지역 관리 및 활성화”란 도시 내 산업구조의 변화, 주변 지역 환경의 악화 등으로 변화하는 공업지역에 지역특성에 맞는 체계적인 계획을 수립하여 관리하고 지원함으로써 지역 산업생태계 구축을 통하여 도시 경쟁력을 강화하고 도시환경이 개선되도록 하는 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«공업지역기본계획» : LegalTerm .urbanIndustry :=
  ⟨"공업지역기본계획", "제2조제1항제3호", "“공업지역기본계획”이란 제4조에 따른 국가공업지역기본방침에 따라 공업지역 전부에 대하여 공업지역 관리 및 활성화에 관한 정책방향을 수립하는 계획을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«지원기반시설» : LegalTerm .urbanIndustry :=
  ⟨"지원기반시설", "제2조제1항제4호", "“지원기반시설”이란 공업지역의 관리, 정비 및 산업기능 활성화에 필요한 다음 각 목의 시설을 말한다.\n가. 「국토의 계획 및 이용에 관한 법률」 제2조제6호에 따른 기반시설\n나. 그 밖에 공업지역 관리 및 활성화에 필요한 시설로서 대통령령으로 정하는 시설"⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«공업지역정비구역» : LegalTerm .urbanIndustry :=
  ⟨"공업지역정비구역", "제2조제1항제5호", "“공업지역정비구역”이란 공업지역 중 계획적이고 체계적인 관리와 효율적인 정비사업 시행을 위하여 제13조, 제22조 및 제23조에 따라 지정ㆍ고시하는 산업정비구역 및 산업혁신구역을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«공업지역정비계획» : LegalTerm .urbanIndustry :=
  ⟨"공업지역정비계획", "제2조제1항제6호", "“공업지역정비계획”이란 산업정비구역 및 산업혁신구역에서 공업지역정비사업을 계획적이고 체계적으로 추진하기 위한 토지이용ㆍ유치업종ㆍ지원기반시설의 설치 등에 관한 산업정비구역계획 및 산업혁신구역계획을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«공업지역정비사업» : LegalTerm .urbanIndustry :=
  ⟨"공업지역정비사업", "제2조제1항제7호", "“공업지역정비사업”이란 산업정비구역 또는 산업혁신구역에서 제13조, 제22조 및 제23조에 따라 수립ㆍ시행하는 사업을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«공공임대 산업시설» : LegalTerm .urbanIndustry :=
  ⟨"공공임대 산업시설", "제2조제1항제8호", "“공공임대 산업시설”이란 10년 이상 임대 또는 임대한 후 분양전환을 할 목적으로 공급하는 공장, 제조업소, 연구시설 등으로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«토지등» : LegalTerm .urbanIndustry :=
  ⟨"토지등", "제2조제1항제9호", "“토지등”이란 「공익사업을 위한 토지 등의 취득 및 보상에 관한 법률」 제3조에 따른 토지ㆍ물건 또는 권리를 말한다."⟩

/-- 제51조제1항. 설치 선언. -/
def «설치».«중앙공업지역관리통합심의위원회» : Institution .urbanIndustry :=
  ⟨"중앙공업지역관리통합심의위원회", "제51조제1항", .required, "제50조제2항에 따른 산업정비구역의 지정 및 산업정비구역계획의 수립, 산업혁신구역의 지정 및 산업혁신구역계획의 수립, 실시계획 인가와 관련된 다음 각 호의 사항을 심의하기 위하여 국토교통부에 중앙공업지역관리통합심의위원회(이하 “통합심의위원회”라 한다)를 둔다.\n1. 「국토의 계획 및 이용에 관한 법률」 제2조제4호에 따른 도시ㆍ군관리계획에 관한 사항\n2. 「국가통합교통체계효율화법」 제2조제15호에 따른 복합환승센터에 관한 사항\n3. 「도시교통정비 촉진법」 제17조에 따른 교통영향평가\n4. 「산지관리법」 제8조에 따른 해당 공업지역 등에 속한 산지의 이용계획\n5. 「에너지이용 합리화법」 제10조에 따른 에너지사용계획\n6. 「자연재해대책법」 제4조에 따른 재해영향평가\n7. 「교육환경 보호에 관한 법률」 제6조에 따른 교육환경에 대한 평가\n8. 「경관법」 제27조 및 제28조에 따른 경관 심의\n9. 「건축법」 제4조에 따른 건축위원회 심의\n10. 그 밖에 국토교통부장관이 필요하다고 인정하여 통합심의위원회 회의에 부치는 사항"⟩

/-- 제51조제11항. 설치 선언. -/
def «설치».«지방공업지역관리통합심의위원회» : Institution .urbanIndustry :=
  ⟨"지방공업지역관리통합심의위원회", "제51조제11항", .required, "시장ㆍ군수등은 해당 지방자치단체에 제1항과 관련하여 통합심의위원회의 심의 대상에 해당되는 사항을 심의하기 위하여 지방공업지역관리통합심의위원회를 둔다. 이 경우 지방공업지역관리통합심의위원회의 구성ㆍ운영 및 심의절차 등은 제2항부터 제10항까지의 규정을 준용한다. 이 경우 제3항제3호 및 제10항제1호 중 “중앙도시계획위원회”는 각각 “지방도시계획위원회”로 보고, 제3항제2호 및 제9항 후단 중 “국토교통부장관”은 각각 “시장ㆍ군수등”으로 본다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제51조제5항. 공업지역관리통합심의위원회 등의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제80조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제79조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항제8호. ‘공공임대 산업시설’의 정의 중 ‘10년 이상’. -/
abbrev bound2p1i8 (years : Nat) : Prop :=
  years ≥ 10

/-- 제4조제1항. 국가공업지역기본방침의 수립 중 ‘10년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 10

/-- 제4조제1항. 국가공업지역기본방침의 수립 중 ‘5년마다’. -/
abbrev cycle4p1n2 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 국가공업지역기본방침의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조제1항. 공업지역기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제9조제2항. 공업지역기본계획 수립을 위한 주민 등의 의견청취 중 ‘60일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제10조제1항. 공업지역기본계획의 확정 및 공고 중 ‘3인 이상’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제10조제4항. 공업지역기본계획의 확정 및 공고 중 ‘30일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조. 공업지역기본계획의 정비 중 ‘5년마다’. -/
abbrev cycle11 (years : Nat) : Prop :=
  years = 5

/-- 제11조. 공업지역기본계획의 정비 중 ‘매년’의 주기. -/
abbrev annual11 (years : Nat) : Prop :=
  years = 1

/-- 제15조제2항. 산업정비구역의 지정 제안 중 ‘30일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 산업정비구역계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems16p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17 ∧ item18 ∧ item19

/-- 제19조제2항. 도시계획위원회의 심의 등 중 ‘30일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제20조제2항. 산업정비구역의 지정고시 등 중 ‘14일 이상’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제20조제6항. 산업정비구역의 지정고시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2항. 산업정비구역 등의 지정해제 등 중 ‘1년 이내’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제3항. 산업정비구역 등의 지정해제 등 중 ‘14일 이상’. -/
abbrev bound21p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제22조제3항. 산업혁신구역의 지정 및 산업혁신구역계획의 결정 중 각 호의 결합(모두). -/
abbrev allItems22p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17 ∧ item18 ∧ item19 ∧ item20 ∧ item21

/-- 제23조제4항. 시장ㆍ군수등 외 산업혁신구역계획의 승인 등 중 ‘30일 이내’. -/
abbrev bound23p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제1항. 산업혁신구역의 지정해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항제2호. 산업혁신구역의 지정해제 등 중 ‘3년 이내’. -/
abbrev bound24p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제2항. 산업혁신구역의 지정해제 등 중 ‘14일 이상’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제27조제2항. 사업시행자 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제29조제1항. 공업지역정비사업 총괄사업관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제5항. 실시계획의 작성 및 인가 등 중 ‘14일 이상’. -/
abbrev bound30p5 (days : Nat) : Prop :=
  days ≥ 14

/-- 제32조제3항. 관련 인ㆍ허가등의 의제 중 ‘30일 이내’. -/
abbrev bound32p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제33조제1항. 사업의 시행방식 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제1항. 환지방식에 의한 사업시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제5항. 공업지역정비구역 밖의 지원기반시설의 설치비용 중 ‘20일 이내’. -/
abbrev bound47p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제47조제5항. 공업지역정비구역 밖의 지원기반시설의 설치비용 중 ‘15일 이내’. -/
abbrev bound47p5n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제49조제1항. 공업지역정비사업채권의 매입 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제2항. 공업지역관리통합심의위원회 등 중 ‘30명 이내’. -/
abbrev bound51p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제51조제4항. 공업지역관리통합심의위원회 등 중 ‘7일 이내’. -/
abbrev bound51p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제51조제5항. 공업지역관리통합심의위원회 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes51p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제67조제2항. 국ㆍ공유지의 처분협의 중 ‘30일 이내’. -/
abbrev bound67p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제69조제1항. 결합개발 등에 관한 적용 기준 완화의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제73조. 법률 등의 위반자에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem73 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조제2항. 공업지역종합정보망의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation77p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제79조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound79p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제79조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount79p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제79조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제79조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound79p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제79조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount79p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제79조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound79p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제79조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount79p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제79조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound79p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제79조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount79p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제80조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare80 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제81조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem81 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount82p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제82조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제82조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount82p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.UrbanIndustry
