import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공항시설법 -/

namespace KoreanLaw.AirportFacilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«항공기» : LegalTerm .airportFacilities :=
  ⟨"항공기", "제2조제1호", "“항공기”란 「항공안전법」 제2조제1호에 따른 항공기를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«비행장» : LegalTerm .airportFacilities :=
  ⟨"비행장", "제2조제2호", "“비행장”이란 항공기ㆍ경량항공기ㆍ초경량비행장치의 이륙[이수(離水)를 포함한다. 이하 같다]과 착륙[착수(着水)를 포함한다. 이하 같다]을 위하여 사용되는 육지 또는 수면(水面)의 일정한 구역으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공항» : LegalTerm .airportFacilities :=
  ⟨"공항", "제2조제3호", "“공항”이란 공항시설을 갖춘 공공용 비행장으로서 국토교통부장관이 그 명칭ㆍ위치 및 구역을 지정ㆍ고시한 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공항구역» : LegalTerm .airportFacilities :=
  ⟨"공항구역", "제2조제4호", "“공항구역”이란 공항으로 사용되고 있는 지역과 공항ㆍ비행장개발예정지역 중 「국토의 계획 및 이용에 관한 법률」 제30조 및 제43조에 따라 도시ㆍ군계획시설로 결정되어 국토교통부장관이 고시한 지역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«비행장구역» : LegalTerm .airportFacilities :=
  ⟨"비행장구역", "제2조제5호", "“비행장구역”이란 비행장으로 사용되고 있는 지역과 공항ㆍ비행장개발예정지역 중 「국토의 계획 및 이용에 관한 법률」 제30조 및 제43조에 따라 도시ㆍ군계획시설로 결정되어 국토교통부장관이 고시한 지역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공항ㆍ비행장개발예정지역» : LegalTerm .airportFacilities :=
  ⟨"공항ㆍ비행장개발예정지역", "제2조제6호", "“공항ㆍ비행장개발예정지역”이란 공항 또는 비행장 개발사업을 목적으로 제4조에 따라 국토교통부장관이 공항 또는 비행장의 개발에 관한 기본계획으로 고시한 지역을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공항시설» : LegalTerm .airportFacilities :=
  ⟨"공항시설", "제2조제7호", "“공항시설”이란 공항구역에 있는 시설과 공항구역 밖에 있는 시설 중 대통령령으로 정하는 시설로서 국토교통부장관이 지정한 다음 각 목의 시설을 말한다.\n가. 항공기의 이륙ㆍ착륙 및 항행을 위한 시설과 그 부대시설 및 지원시설\n나. 항공 여객 및 화물의 운송을 위한 시설과 그 부대시설 및 지원시설\n다. 항공기와 조류(鳥類)의 충돌(이하 “조류충돌”이라 한다)을 예방하기 위한 시설과 그 부대시설 및 지원시설"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«비행장시설» : LegalTerm .airportFacilities :=
  ⟨"비행장시설", "제2조제8호", "“비행장시설”이란 비행장에 설치된 항공기의 이륙ㆍ착륙을 위한 시설과 그 부대시설로서 국토교통부장관이 지정한 시설을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«공항개발사업» : LegalTerm .airportFacilities :=
  ⟨"공항개발사업", "제2조제9호", "“공항개발사업”이란 이 법에 따라 시행하는 다음 각 목의 사업을 말한다.\n가. 공항시설의 신설ㆍ증설ㆍ정비 또는 개량에 관한 사업\n나. 공항개발에 따라 필요한 접근교통수단 및 항만시설 등 기반시설의 건설에 관한 사업\n다. 공항이용객 및 항공과 관련된 업무종사자를 위한 사업 등 대통령령으로 정하는 사업"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«비행장개발사업» : LegalTerm .airportFacilities :=
  ⟨"비행장개발사업", "제2조제10호", "“비행장개발사업”이란 이 법에 따라 시행하는 다음 각 목의 사업을 말한다.\n가. 비행장시설의 신설ㆍ증설ㆍ정비 또는 개량에 관한 사업\n나. 비행장개발에 따라 필요한 접근교통수단 등 기반시설의 건설에 관한 사업"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«공항운영자» : LegalTerm .airportFacilities :=
  ⟨"공항운영자", "제2조제11호", "“공항운영자”란 「항공사업법」 제2조제34호에 따른 공항운영자를 말한다."⟩

/-- 제2조제11호의2. 정의 선언. -/
def «정의».«항공관련업무 수행단체» : LegalTerm .airportFacilities :=
  ⟨"항공관련업무 수행단체", "제2조제11호의2", "“항공관련업무 수행단체”란 「항공보안법」 제12조에 따른 공항시설 보호구역(이하 “보호구역”이라 한다)에서 공항시설의 유지ㆍ보수, 항공기에 대한 정비ㆍ급유, 항공화물 또는 수하물의 하역 등 대통령령으로 정하는 항공 관련 업무를 수행하는 다음 각 목의 법인, 기관 또는 단체를 말한다.\n가. 공항운영자\n나. 「항공사업법」 제2조제8호에 따른 항공운송사업자(이하 “항공운송사업자”라 한다), 같은 조 제18호 및 제20호에 따른 항공기정비업자 및 항공기취급업자\n다. 「항공보안법」 제2조제6호에 따른 공항상주업체\n라. 그 밖에 대통령령으로 정하는 법인, 기관 또는 단체"⟩

/-- 제2조제11호의3. 정의 선언. -/
def «정의».«지상안전사고» : LegalTerm .airportFacilities :=
  ⟨"지상안전사고", "제2조제11호의3", "“지상안전사고”란 보호구역에서 항공관련업무 수행단체가 수행하는 업무와 관련하여 사람, 차량 또는 장비로 인하여 인적 또는 물적 피해가 발생한 사고를 말한다. 다만, 「항공안전법」 제2조제6호, 제9호 및 제10호에 따른 항공기사고, 항공기준사고 및 항공안전장애는 제외한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«활주로» : LegalTerm .airportFacilities :=
  ⟨"활주로", "제2조제12호", "“활주로”란 항공기 착륙과 이륙을 위하여 국토교통부령으로 정하는 크기로 이루어지는 공항 또는 비행장에 설정된 구역을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«착륙대» : LegalTerm .airportFacilities :=
  ⟨"착륙대", "제2조제13호", "“착륙대”(着陸帶)란 활주로와 항공기가 활주로를 이탈하는 경우 항공기와 탑승자의 피해를 줄이기 위하여 활주로 주변에 설치하는 안전지대로서 국토교통부령으로 정하는 크기로 이루어지는 활주로 중심선에 중심을 두는 직사각형의 지표면 또는 수면을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«장애물 제한표면» : LegalTerm .airportFacilities :=
  ⟨"장애물 제한표면", "제2조제14호", "“장애물 제한표면”이란 항공기의 안전운항을 위하여 공항 또는 비행장 주변에 장애물(항공기의 안전운항을 방해하는 지형ㆍ지물 등을 말한다)의 설치 등이 제한되는 표면으로서 대통령령으로 정하는 구역을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«항행안전시설» : LegalTerm .airportFacilities :=
  ⟨"항행안전시설", "제2조제15호", "“항행안전시설”이란 유선통신, 무선통신, 인공위성, 불빛, 색채 또는 전파(電波)를 이용하여 항공기의 항행을 돕기 위한 시설로서 국토교통부령으로 정하는 시설을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«항공등화» : LegalTerm .airportFacilities :=
  ⟨"항공등화", "제2조제16호", "“항공등화”란 불빛, 색채 또는 형상(形象)을 이용하여 항공기의 항행을 돕기 위한 항행안전시설로서 국토교통부령으로 정하는 시설을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«항행안전무선시설» : LegalTerm .airportFacilities :=
  ⟨"항행안전무선시설", "제2조제17호", "“항행안전무선시설”이란 전파를 이용하여 항공기의 항행을 돕기 위한 시설로서 국토교통부령으로 정하는 시설을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«항공정보통신시설» : LegalTerm .airportFacilities :=
  ⟨"항공정보통신시설", "제2조제18호", "“항공정보통신시설”이란 전기통신을 이용하여 항공교통업무에 필요한 정보를 제공ㆍ교환하기 위한 시설로서 국토교통부령으로 정하는 시설을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«이착륙장» : LegalTerm .airportFacilities :=
  ⟨"이착륙장", "제2조제19호", "“이착륙장”이란 비행장 외에 경량항공기 또는 초경량비행장치의 이륙 또는 착륙을 위하여 사용되는 육지 또는 수면의 일정한 구역으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«항공학적 검토» : LegalTerm .airportFacilities :=
  ⟨"항공학적 검토", "제2조제20호", "“항공학적 검토”란 항공안전과 관련하여 시계비행 및 계기비행절차 등에 대한 위험을 확인하고 수용할 수 있는 안전수준을 유지하면서도 그 위험을 제거하거나 줄이는 방법을 찾기 위하여 계획된 검토 및 평가를 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«공항 표점» : LegalTerm .airportFacilities :=
  ⟨"공항 표점", "제2조제21호", "“공항 표점”이란 공항의 대표적인 지리적 위치를 나타내는 지점으로서 국토교통부장관이 제4조제6항에 따른 기본계획 또는 제7조제6항에 따른 실시계획에 포함하여 고시하는 지점을 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«조류유인환경» : LegalTerm .airportFacilities :=
  ⟨"조류유인환경", "제2조제22호", "“조류유인환경”이란 공항 주변에 조류를 유인하거나 서식하게 할 가능성이 있는 환경이나 시설로서 공항 표점으로부터의 거리에 따라 조류충돌 위험을 증가시킬 가능성을 고려하여 국토교통부령으로 정하는 것을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«공항개발기술심의위원회» : Institution .airportFacilities :=
  ⟨"공항개발기술심의위원회", "제5조제1항", .optional, "국토교통부장관은 공항개발사업 또는 비행장개발사업(이하 “개발사업”이라 한다)에 따른 건설기술ㆍ교통영향 등에 관한 중요 사항을 심의하기 위하여 필요한 경우 공항개발기술심의위원회(이하 “기술심의위원회”라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제5조제3항. 설치 선언. -/
def «설치».«소위원회» : Institution .airportFacilities :=
  ⟨"소위원회", "제5조제3항", .optional, "기술심의위원회의 위원장은 기술심의위원회의 심의를 효율적으로 수행하고, 기술심의위원회에서 위임한 사항을 심의하기 위하여 필요한 경우에는 분야별 소위원회를 구성ㆍ운영할 수 있다."⟩

/-- 제31조의8제1항. 설치 선언. -/
def «설치».«조류충돌예방위원회» : Institution .airportFacilities :=
  ⟨"조류충돌예방위원회", "제31조의8제1항", .required, "국토교통부장관은 조류충돌 예방에 관한 사항을 심의하기 위하여 국토교통부에 조류충돌예방위원회(이하 이 조에서 “예방위원회”라 한다)를 둔다."⟩

/-- 제31조의9제1항. 설치 선언. -/
def «설치».«공항별 조류충돌예방위원회» : Institution .airportFacilities :=
  ⟨"공항별 조류충돌예방위원회", "제31조의9제1항", .required, "공항운영자는 다음 각 호의 업무를 수행하기 위하여 공항별 조류충돌예방위원회를 둔다.\n1. 조류충돌 정보와 조류관측 정보의 수집과 교환\n2. 항공기와 조류ㆍ야생동물의 효과적인 충돌 예방방법 개발 및 제31조의5제1항에 따른 전담인력ㆍ장비의 운용 검토\n3. 공항별위험관리계획의 적정성 심의 및 시행에 대한 평가\n4. 제31조의10에 따른 조류충돌 위험도 평가에 대한 점검 및 활용\n5. 그 밖에 조류충돌 예방에 필요한 사항"⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«항공학적 검토위원회» : Institution .airportFacilities :=
  ⟨"항공학적 검토위원회", "제35조제1항", .optional, "국토교통부장관은 항공학적 검토에 관한 사항을 심의ㆍ의결하기 위하여 필요한 경우 항공학적 검토위원회(이하 이 조에서 “위원회”라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제71조제1항. 정의 선언. -/
def «정의».«범칙행위» : LegalTerm .airportFacilities :=
  ⟨"범칙행위", "제71조제1항", "이 장에서 “범칙행위”란 제67조의2에 해당하는 위반행위를 뜻하며, 그 구체적인 범위는 대통령령으로 정한다."⟩

/-- 제71조제2항. 정의 선언. -/
def «정의».«범칙자» : LegalTerm .airportFacilities :=
  ⟨"범칙자", "제71조제2항", "이 장에서 “범칙자”란 범칙행위를 한 사람으로서 다음 각 호의 어느 하나에 해당하지 아니하는 사람을 뜻한다.\n1. 범칙행위를 한 날부터 1년 이내에 3회 이상 위반행위를 한 사람\n2. 그 밖에 죄를 범한 동기, 수단 및 결과 등을 헤아려 통고처분을 하는 것이 타당하지 아니하다고 인정되는 사람"⟩

/-- 제71조제3항. 정의 선언. -/
def «정의».«범칙금» : LegalTerm .airportFacilities :=
  ⟨"범칙금", "제71조제3항", "이 장에서 “범칙금”이란 범칙자가 제72조에 따른 통고처분에 따라 국고 또는 제주특별자치도의 금고에 내야 할 금전을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 공항개발 종합계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제35조제5항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
위원회의 위원 중 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 공항개발 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제1항제2호. 공항개발 종합계획의 수립 중 ‘300억원 이상’(원 단위). -/
abbrev amount3p1i2 (won : Nat) : Prop :=
  won ≥ 30000000000

/-- 제4조제3항. 공항개발 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제4조제7항. 공항개발 기본계획의 수립 중 ‘14일 이상’. -/
abbrev bound4p7 (days : Nat) : Prop :=
  days ≥ 14

/-- 제5조제2항. 공항개발기술심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제2항. 공항개발기술심의위원회 중 ‘100명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 100

/-- 제7조제2항. 실시계획의 수립ㆍ승인 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조제4항. 국공유지의 처분제한 등 중 ‘30일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제2항. 행위 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 토지의 매수청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 매수청구의 절차 등 중 ‘6개월 이내’. -/
abbrev bound15p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제1항. 개발사업의 촉진과 품질향상 등을 위한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제8항. 준공확인 중 ‘20일 이내’. -/
abbrev bound20p8 (days : Nat) : Prop :=
  days ≤ 20

/-- 제25조제6항. 이착륙장 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제6항제1호. 이착륙장 중 ‘1년 이내’. -/
abbrev bound25p6i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제7항. 이착륙장 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제8항. 이착륙장 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의3제2항. 항공관련업무종사자의 준수사항 중 ‘1년 이내’. -/
abbrev bound31s3p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조의3제2항. 항공관련업무종사자의 준수사항 중 ‘1년 이내’. -/
abbrev bound31s3p2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조의6제1항. 조류충돌 예방 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle31s6p1 (years : Nat) : Prop :=
  years = 5

/-- 제31조의7제1항. 공항별 조류충돌 위험관리계획 수립 등 중 ‘매년’의 주기. -/
abbrev annual31s7p1 (years : Nat) : Prop :=
  years = 1

/-- 제31조의8제2항. 조류충돌예방위원회의 구성ㆍ운영 중 ‘30명 이내’. -/
abbrev bound31s8p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제31조의10제1항. 조류충돌 위험도 평가 중 ‘매년’의 주기. -/
abbrev annual31s10p1 (years : Nat) : Prop :=
  years = 1

/-- 제32조제3항. 사용료의 징수 등 중 ‘10일 이내’. -/
abbrev bound32p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제35조제3항. 항공학적 검토위원회 중 ‘10명 이내’. -/
abbrev bound35p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제36조제5항. 항공장애 표시등의 설치 등 중 ‘15일 이내’. -/
abbrev bound36p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제36조제6항. 항공장애 표시등의 설치 등 중 ‘15일 이내’. -/
abbrev bound36p6 (days : Nat) : Prop :=
  days ≤ 15

/-- 제39조제4항. 공항운영규정 중 ‘20일 이내’. -/
abbrev bound39p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제41조제1항. 공항운영증명 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item2s2 item2s3 item2s4 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4 ∨ item5

/-- 제41조제1항. 공항운영증명 취소 등 중 ‘6개월 이내’. -/
abbrev bound41p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제2항. 사업시행자등의 지위승계 중 ‘15일 이내’. -/
abbrev bound42p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제43조제3항. 항행안전시설의 설치 중 ‘15일 이내’. -/
abbrev bound43p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제44조제2항. 항행안전시설 설치 실시계획의 수립ㆍ승인 등 중 각 호의 결합(모두). -/
abbrev allItems44p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제46조제2항. 항행안전시설의 변경 중 ‘15일 이내’. -/
abbrev bound46p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제50조제3항. 항행안전시설 사용료 중 ‘10일 이내’. -/
abbrev bound50p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제51조제2항. 항행안전시설설치자등의 지위승계 중 ‘15일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제55조의2제1항. 대체안전수단의 인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조의2제6항. 대체안전수단의 인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s2p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제6항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제1호. 시정명령 등 중 ‘1년 이내’. -/
abbrev bound57i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조제1항. 허가 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제59조제1항. 과징금의 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제62조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제63조. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle63 (years : Nat) : Prop :=
  years = 3

/-- 제64조제1항. 공항운영증명에 관한 죄 중 ‘3년 이하’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제64조제1항. 공항운영증명에 관한 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount64p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제64조제2항. 공항운영증명에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조제2항. 공항운영증명에 관한 죄 중 ‘2년 이하’. -/
abbrev bound64p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조제2항. 공항운영증명에 관한 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount64p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제64조의2. 대체안전수단 인정 등의 위반의 죄 중 ‘3년 이하’. -/
abbrev bound64s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제64조의2. 대체안전수단 인정 등의 위반의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount64s2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제65조. 개발사업에 따른 시설의 불법 사용 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem65 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제65조. 개발사업에 따른 시설의 불법 사용 등의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount65 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제66조. 명령 등의 위반 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem66 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제66조. 명령 등의 위반 죄 중 ‘1년 이하’. -/
abbrev bound66 (years : Nat) : Prop :=
  years ≤ 1

/-- 제66조. 명령 등의 위반 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount66 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제67조. 업무방해 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조. 업무방해 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount67 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제67조의2. 제지ㆍ퇴거명령에 대한 불이행의 죄 중 ‘20만원 이하’(원 단위). -/
abbrev amount67s2 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제68조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare68 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제69조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제69조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount69p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제69조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제69조제2항. 과태료 중 ‘400만원 이하’(원 단위). -/
abbrev amount69p2 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제69조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제69조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount69p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제69조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제69조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount69p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제69조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p5 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제69조제5항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount69p5 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제70조제1항제1호. 이행강제금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount70p1i1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제70조제1항제2호. 이행강제금 중 ‘500만원 이하’(원 단위). -/
abbrev amount70p1i2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제71조제2항. 통칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제71조제2항제1호. 통칙 중 ‘1년 이내’. -/
abbrev bound71p2i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제71조제2항제1호. 통칙 중 ‘3회 이상’. -/
abbrev bound71p2i1n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제73조제1항. 범칙금의 납부 등 중 ‘10일 이내’. -/
abbrev bound73p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제73조제1항. 범칙금의 납부 등 중 ‘5일 이내’. -/
abbrev bound73p1n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제73조제2항. 범칙금의 납부 등 중 ‘20일 이내’. -/
abbrev bound73p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제74조제1항. 통고처분 불이행자 등의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.AirportFacilities
