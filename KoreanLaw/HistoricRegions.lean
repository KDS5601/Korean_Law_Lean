import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 역사문화권 정비 등에 관한 특별법 -/

namespace KoreanLaw.HistoricRegions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«역사문화권» : LegalTerm .historicRegions :=
  ⟨"역사문화권", "제2조제1호", "“역사문화권”이란 역사적으로 중요한 유형ㆍ무형 유산의 생산 및 축적을 통해 고유한 정체성을 형성ㆍ발전시켜 온 권역으로 현재 문헌기록과 유적ㆍ유물을 통해 밝혀진 다음 각 목의 권역을 말한다.\n가. 고구려역사문화권: 서울, 경기, 충북지역 등을 중심으로 고구려 시대의 유적ㆍ유물이 분포되어 있는 지역\n나. 백제역사문화권: 서울, 경기, 충청, 전북지역을 중심으로 백제 시대의 유적ㆍ유물이 분포되어 있는 지역\n다. 신라역사문화권: 경북지역을 중심으로 신라와 통일 신라 시대의 유적ㆍ유물이 분포되어 있는 지역\n라. 가야역사문화권: 경남, 경북, 부산, 전남, 전북지역을 중심으로 가야 시대의 유적ㆍ유물이 분포되어 있는 지역\n마. 마한역사문화권: 충청, 광주, 전남, 전북지역을 중심으로 마한 시대의 유적ㆍ유물이 분포되어 있는 지역\n바. 탐라역사문화권: 제주지역을 중심으로 탐라 시대의 유적ㆍ유물이 분포되어 있는 지역\n사. 중원역사문화권: 충북, 강원, 경북, 경기지역을 중심으로 고구려ㆍ백제ㆍ신라 시대의 유적ㆍ유물이 분포되어 있는 지역\n아. 예맥역사문화권: 강원지역을 중심으로 예맥 시대의 유적ㆍ유물이 분포되어 있는 지역\n자. 후백제역사문화권: 충북, 충남, 전북, 광주, 전남, 경북지역을 중심으로 후백제 시대의 유적ㆍ유물이 분포되어 있는 지역"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«역사문화환경» : LegalTerm .historicRegions :=
  ⟨"역사문화환경", "제2조제2호", "“역사문화환경”이란 역사문화권의 생성ㆍ발전의 배경이 되는 자연환경과 고유한 정체성을 형성하는 유형ㆍ무형 유산 등 역사문화권을 구성하는 일체의 요소를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«역사문화권정비사업» : LegalTerm .historicRegions :=
  ⟨"역사문화권정비사업", "제2조제3호", "“역사문화권정비사업”이란 역사문화환경을 조사ㆍ연구ㆍ발굴ㆍ복원ㆍ보존ㆍ정비 및 육성함으로써 지역의 문화발전 및 지역경제 활성화 등 지역 발전에 기여하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«역사문화권정비구역» : LegalTerm .historicRegions :=
  ⟨"역사문화권정비구역", "제2조제4호", "“역사문화권정비구역”이란 역사문화권정비사업을 시행하기 위하여 제14조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«역사문화권정비위원회» : Institution .historicRegions :=
  ⟨"역사문화권정비위원회", "제6조제1항", .required, "다음 각 호의 사항을 심의하고 역사문화권정비사업(이하 “정비사업”이라 한다)을 효율적으로 추진하기 위하여 국가유산청에 역사문화권정비위원회(이하 “위원회”라 한다)를 둔다.\n1. 역사문화권에 관한 주요 정책과 제도에 관한 사항\n2. 제9조에 따른 기본계획의 결정에 관한 사항\n3. 제14조 및 제15조에 따른 정비구역의 지정ㆍ해제 또는 변경에 관한 사항\n4. 제17조에 따른 시행계획의 승인 또는 변경에 관한 사항\n5. 제18조에 따른 사업시행자 지정에 관한 사항\n6. 역사문화권 정비 관련 관계 행정기관의 장 및 지방자치단체의 장과의 의견 조정에 관한 사항\n7. 그 밖에 정비사업과 관련하여 중요하다고 판단되는 사항"⟩

/-- 제6조제5항. 설치 선언. -/
def «설치».«분과위원회» : Institution .historicRegions :=
  ⟨"분과위원회", "제6조제5항", .optional, "위원회의 업무를 효율적으로 추진하기 위하여 분과위원회를 둘 수 있다. 이 경우 분과위원회의 심의를 받으면 위원회의 심의를 받은 것으로 본다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«역사문화권 연구재단» : Institution .historicRegions :=
  ⟨"역사문화권 연구재단", "제27조제1항", .optional, "지방자치단체는 역사문화권 정비 및 역사문화환경의 조성과 관련된 각종 활동의 체계적 수행 및 연속성 보장을 위하여 역사문화권 연구재단(이하 “재단”이라 한다)을 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조제2항. 재단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제32조. 이 조항이 열거한 대상자를 형법 제129조부터 제132조까지 적용할 때의 공무원 의제에 한정한다. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 역사문화권정비위원회 중 ‘30명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제6조제3항. 역사문화권정비위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 정비구역 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제1항. 행위 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제4항. 행위 등의 제한 중 ‘30일 이내’. -/
abbrev bound16p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제2항. 시행계획의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems17p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제20조제3항. 실시계획의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조. 벌칙 중 ‘3년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare34 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제35조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.HistoricRegions
