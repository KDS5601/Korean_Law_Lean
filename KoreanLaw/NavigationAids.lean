import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항로표지법 -/

namespace KoreanLaw.NavigationAids

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«항로표지» : LegalTerm .navigationAids :=
  ⟨"항로표지", "제2조제1호", "“항로표지”란 항행하는 선박에 대하여 등광(燈光)ㆍ형상(形象)ㆍ색채ㆍ음향ㆍ전파 등을 수단으로 선박의 위치ㆍ방향 및 장애물의 위치 등을 알려주는 항행보조시설로서 광파(光波)표지, 형상표지, 음파표지, 전파표지 및 특수신호표지 등 해양수산부령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«항로표지 부속시설» : LegalTerm .navigationAids :=
  ⟨"항로표지 부속시설", "제2조제2호", "“항로표지 부속시설”이란 항로표지에 부속된 다음 각 목의 어느 하나에 해당하는 시설을 말한다.\n가. 항로표지로의 진입로\n나. 항로표지의 관리를 위한 사무실ㆍ숙소ㆍ동력실ㆍ창고 등의 용도로 사용되는 건축물(「건축법」 제2조제1항제2호에 따른 건축물을 말한다)\n다. 나목에 따른 건축물에 설치된 건축설비(「건축법」 제2조제1항제4호에 따른 건축설비를 말한다)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«항로표지 장비ㆍ용품ㆍ설비ㆍ체계» : LegalTerm .navigationAids :=
  ⟨"항로표지 장비ㆍ용품ㆍ설비ㆍ체계", "제2조제3호", "“항로표지 장비ㆍ용품ㆍ설비ㆍ체계”란 등명기(燈明器), 제어반, 충방전(充放電)조절기 및 축전지 등 기계류와 프로그램, 어플리케이션 등 항로표지의 기능 유지 및 관리를 위하여 필요한 장비, 용품, 설비 및 체계(이하 “항로표지 장비ㆍ용품등”이라 한다)를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«항로표지 지능정보화» : LegalTerm .navigationAids :=
  ⟨"항로표지 지능정보화", "제2조제4호", "“항로표지 지능정보화”란 인공지능, 정보통신기술 등의 지능정보기술이나 그 밖의 다른 기술을 항로표지 분야에 적용ㆍ융합하여 항로표지의 설치 및 시설관리를 효율화ㆍ고도화하는 것을 말한다."⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«한국항로표지기술원» : Institution .navigationAids :=
  ⟨"한국항로표지기술원", "제41조제1항", .required, "항로표지에 관한 기술개발 및 항로표지 관련 시설의 효율적 관리 등을 위하여 한국항로표지기술원(이하 “기술원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제41조제3항. 기술원의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제52조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
검사대행기관의 임직원 및 제51조제2항에 따른 위탁사무에 종사하는 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제2항. 항로표지 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제8조제1항. 항로표지 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조의2제3항. 항로표지 기본계획 및 시행계획의 국회 제출 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 공사구역을 표시하는 항로표지 등의 설치ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제4항. 침선표지의 설치ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제4항. 허가 등의 의제 중 ‘10일 이내’. -/
abbrev bound15p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제18조제2항. 사설항로표지의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제5항. 사설항로표지의 관리 중 ‘6일 이내’. -/
abbrev bound18p5 (days : Nat) : Prop :=
  days ≤ 6

/-- 제19조제3항. 사설항로표지의 현황변경 등 중 ‘6일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 6

/-- 제21조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제1항. 사설항로표지관리원의 관리 중 ‘6개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제2항. 사설항로표지관리원의 관리 중 ‘15일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제23조제2항. 위탁관리업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조제4항. 위탁관리업의 등록 등 중 ‘30일 이내’. -/
abbrev bound23p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제3항. 권리ㆍ의무의 승계 중 ‘30일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제1항. 위탁관리업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제26조제1항. 위탁관리업의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제1항제8호. 위탁관리업의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound26p1i8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제2항. 위탁관리업의 등록취소 등 중 ‘15일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제40조. 검사대행기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제41조제6항. 한국항로표지기술원의 설립 등 중 각 호의 결합(모두). -/
abbrev allItems41p6 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제43조의4제2항. 보호조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제2항. 항로표지 전문인력 양성 및 관리 중 각 호의 결합(모두). -/
abbrev allItems46p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제46조제5항. 항로표지 전문인력 양성 및 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조의2제1항. 자격증 등의 대여 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound53p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제53조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제53조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제53조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound53p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제53조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제54조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제55조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제55조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제55조제1항제4호. 과태료 중 ‘15일 이내’. -/
abbrev bound55p1i4 (days : Nat) : Prop :=
  days ≤ 15

end KoreanLaw.NavigationAids
