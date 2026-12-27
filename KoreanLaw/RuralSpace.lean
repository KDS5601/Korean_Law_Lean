import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농촌공간 재구조화 및 재생지원에 관한 법률 -/

namespace KoreanLaw.RuralSpace

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농촌» : LegalTerm .ruralSpace :=
  ⟨"농촌", "제2조제1호", "“농촌”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제5호에 따른 농촌을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농촌공간 재구조화» : LegalTerm .ruralSpace :=
  ⟨"농촌공간 재구조화", "제2조제2호", "“농촌공간 재구조화”란 농촌공간의 난개발과 경제적ㆍ사회적ㆍ환경적 불균형 문제를 해소하여 농촌이 삶터ㆍ일터ㆍ쉼터로서의 기능을 회복할 수 있도록 이 법 및 「국토의 계획 및 이용에 관한 법률」을 토대로 농촌공간을 계획적으로 개발ㆍ이용ㆍ보전하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농촌공간 재생» : LegalTerm .ruralSpace :=
  ⟨"농촌공간 재생", "제2조제3호", "“농촌공간 재생”이란 농촌공간의 정비와 함께 일자리ㆍ경제기반 창출, 주거ㆍ정주 환경정비, 교통ㆍ교육ㆍ문화ㆍ복지 등 농촌생활서비스 확충을 통하여 농촌의 삶터ㆍ일터ㆍ쉼터로서의 기능을 회복하거나 증진시키는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«농촌공간 재구조화 및 재생 계획» : LegalTerm .ruralSpace :=
  ⟨"농촌공간 재구조화 및 재생 계획", "제2조제4호", "“농촌공간 재구조화 및 재생 계획”이란 농촌의 경제적ㆍ사회적ㆍ환경적 변화 등에 대응하여 농촌공간의 재구조화와 함께 삶터ㆍ일터ㆍ쉼터로서의 농촌의 기능을 회복 또는 증진시키기 위한 계획으로서, 농촌공간 재구조화 및 재생 기본방침, 농촌공간 재구조화 및 재생 기본계획, 농촌공간 재구조화 및 재생 시행계획, 농촌특화지구계획으로 구분한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농촌공간 재구조화 및 재생 기본방침» : LegalTerm .ruralSpace :=
  ⟨"농촌공간 재구조화 및 재생 기본방침", "제2조제5호", "“농촌공간 재구조화 및 재생 기본방침”이란 국가차원의 농촌공간의 미래상과 장기적인 발전 방향을 제시하는 전략적 계획으로서 농촌공간 재구조화 및 재생 기본계획 수립의 지침이 되는 계획을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«농촌공간 재구조화 및 재생 기본계획» : LegalTerm .ruralSpace :=
  ⟨"농촌공간 재구조화 및 재생 기본계획", "제2조제6호", "“농촌공간 재구조화 및 재생 기본계획”이란 시ㆍ군(통합특별시ㆍ광역시의 군 및 「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제10조제2항에 따른 행정시를 포함한다. 이하 같다)ㆍ구(자치구를 말한다. 이하 같다) 또는 특별자치시 소재 농촌공간의 재구조화와 기능의 재생 또는 증진을 위한 중장기적인 방향을 제시하는 계획으로서 농촌공간 재구조화 및 재생 시행계획과 농촌특화지구계획 수립의 지침이 되는 계획을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«농촌공간 재구조화 및 재생 시행계획» : LegalTerm .ruralSpace :=
  ⟨"농촌공간 재구조화 및 재생 시행계획", "제2조제7호", "“농촌공간 재구조화 및 재생 시행계획”이란 농촌공간 재구조화 및 재생 기본계획을 토대로 농촌공간에 소재한 농촌환경중점관리시설 등을 분리ㆍ이전ㆍ재배치하고 주거ㆍ정주 환경, 일자리ㆍ경제기반, 교통ㆍ교육ㆍ문화ㆍ복지 등 농촌생활서비스를 충실하게 제공하기 위하여 수립하는 실행계획을 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«농촌특화지구계획» : LegalTerm .ruralSpace :=
  ⟨"농촌특화지구계획", "제2조제7호의2", "“농촌특화지구계획”이란 농촌공간 재구조화 및 재생 기본계획을 토대로 농촌특화지구를 지정하고, 지정된 농촌특화지구의 운용 및 관리 등을 위하여 수립하는 계획을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«계획수립권자» : LegalTerm .ruralSpace :=
  ⟨"계획수립권자", "제2조제8호", "“계획수립권자”란 시장ㆍ군수(통합특별시ㆍ광역시의 군수와 「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제11조제2항에 따른 행정시장을 포함한다. 이하 같다)ㆍ구청장(자치구의 구청장을 말한다. 이하 같다) 또는 특별자치시장을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«농촌공간 재구조화 및 재생 사업» : LegalTerm .ruralSpace :=
  ⟨"농촌공간 재구조화 및 재생 사업", "제2조제9호", "“농촌공간 재구조화 및 재생 사업”이란 농촌의 경제적ㆍ사회적ㆍ환경적 변화 등에 대응하여 농촌공간의 재구조화와 함께 삶터ㆍ일터ㆍ쉼터로서의 농촌의 기능을 회복 또는 증진시키기 위하여 시행하는 다음 각 목의 사업을 말한다.\n가. 농촌특화지구의 지정을 통한 공간 정비에 관한 사업\n나. 농촌환경중점관리시설의 이전ㆍ철거ㆍ집단화 또는 정비 사업\n다. 농촌지역 주거 및 정주 여건 개선에 관한 사업\n라. 농촌생활서비스시설 확충 사업\n마. 농촌지역 일자리ㆍ경제기반 구축에 관한 사업\n바. 농촌지역 생활서비스 및 공동체 활성화에 관한 사업\n사. 그 밖에 농촌공간 재구조화 및 재생에 관한 사업"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«농촌특화지구» : LegalTerm .ruralSpace :=
  ⟨"농촌특화지구", "제2조제10호", "“농촌특화지구”란 농촌공간을 효율적으로 개발ㆍ이용ㆍ보전하거나 삶터ㆍ일터ㆍ쉼터로서의 농촌의 기능을 재생ㆍ증진하기 위하여 지정하는 지구를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«농촌협약» : LegalTerm .ruralSpace :=
  ⟨"농촌협약", "제2조제11호", "“농촌협약”이란 농촌공간 재구조화 및 재생 계획을 이행하기 위하여 농림축산식품부장관과 시장ㆍ군수 또는 특별자치시장이 체결하는 협약을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«주민협정» : LegalTerm .ruralSpace :=
  ⟨"주민협정", "제2조제12호", "“주민협정”이란 농촌특화지구 등의 지정, 개발 및 관리 등을 위하여 지역 주민들이 자발적으로 체결하는 협정을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«농촌생활서비스시설» : LegalTerm .ruralSpace :=
  ⟨"농촌생활서비스시설", "제2조제13호", "“농촌생활서비스시설”이란 농촌주민의 일상적 정주 환경을 구성하고 생활 편의를 제공하는 기반시설 및 공동이용시설로서 농림축산식품부령으로 정하는 시설을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«농촌환경중점관리시설» : LegalTerm .ruralSpace :=
  ⟨"농촌환경중점관리시설", "제2조제14호", "“농촌환경중점관리시설”이란 농촌 생활, 경관 및 환경에 부정적 영향을 미치는 시설 중 농촌공간 재구조화 및 재생을 위하여 이전ㆍ철거ㆍ집단화 또는 정비가 필요한 시설로서 농림축산식품부령으로 정하는 시설을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«농촌재생활성화지역» : LegalTerm .ruralSpace :=
  ⟨"농촌재생활성화지역", "제2조제15호", "“농촌재생활성화지역”이란 국가와 지방자치단체의 자원과 역량을 집중함으로써 농촌재생을 위한 사업의 효과를 극대화하려는 전략적 대상지역으로 그 지정 및 해제를 농촌공간 재구조화 및 재생 기본계획으로 결정하는 지역을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«통합지침» : LegalTerm .ruralSpace :=
  ⟨"통합지침", "제2조제16호", "“통합지침”이란 농림축산식품부장관이 농촌공간 재구조화 및 재생 사업의 지원 효과를 높이고 농촌공간 재구조화 및 재생 사업을 통합적으로 지원하기 위한 절차ㆍ방법 등을 농림축산식품부령으로 정한 지침을 말한다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«주민협의회» : Institution .ruralSpace :=
  ⟨"주민협의회", "제23조제1항", .optional, "협정체결자는 주민협정의 체결 및 추진을 위한 자율적 주민대표기구로서 주민협의회(이하 “주민협의회”라 한다)를 설립할 수 있다."⟩

/-- 제32조제1항. 설치 선언. -/
def «설치».«중앙농촌공간정책심의회» : Institution .ruralSpace :=
  ⟨"중앙농촌공간정책심의회", "제32조제1항", .qualified, "농촌공간 재구조화 및 재생 등 농촌공간에 관한 정책을 종합적이고 효율적으로 추진하기 위하여 농림축산식품부 소속으로 중앙농촌공간정책심의회(이하 “중앙정책심의회”라 한다)를 둔다. 다만, 중앙정책심의회의 기능을 담당하기에 적합한 다른 위원회 또는 심의회 등이 있는 경우에는 대통령령으로 정하는 바에 따라 그 조직이 중앙정책심의회의 기능을 대신할 수 있다."⟩

/-- 제33조제1항. 설치 선언. -/
def «설치».«기초농촌공간정책심의회» : Institution .ruralSpace :=
  ⟨"기초농촌공간정책심의회", "제33조제1항", .qualified, "「지방자치법」 제2조에 따른 통합특별시, 광역시, 특별자치시, 도, 특별자치도(이하 “시ㆍ도”라 한다)에 관할 지역의 농촌공간 재구조화 및 재생 정책을 종합적이고 효율적으로 추진하기 위하여 광역농촌공간정책심의회(이하 “광역정책심의회”라 한다)를 두고, 시ㆍ군ㆍ구에 기초농촌공간정책심의회(이하 “기초정책심의회”라 한다)를 둔다. 다만, 대통령령으로 정하는 조건을 충족하는 다른 조직이 있는 경우에는 그 조직이 광역정책심의회 및 기초정책심의회의 기능을 대신할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제46조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제45조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 농촌공간 재구조화 및 재생 기본방침의 수립 중 ‘10년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 10

/-- 제6조제1항. 농촌공간 재구조화 및 재생 기본방침의 수립 중 ‘5년마다’. -/
abbrev cycle6p1n2 (years : Nat) : Prop :=
  years = 5

/-- 제6조제3항. 농촌공간 재구조화 및 재생 기본방침의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제1항. 농촌공간 재구조화 및 재생 기본계획의 수립 중 ‘10년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 10

/-- 제7조제2항. 농촌공간 재구조화 및 재생 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p2 (years : Nat) : Prop :=
  years = 5

/-- 제7조제3항. 농촌공간 재구조화 및 재생 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제8조제2항. 주민 등의 의견청취 중 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제1항. 농촌공간 재구조화 및 재생 시행계획의 수립 중 ‘5년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제2항. 농촌공간 재구조화 및 재생 시행계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제11조제3항. 농촌공간 재구조화 및 재생 시행계획의 승인 중 ‘20일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제11조의2제2항. 농촌특화지구계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems11s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제13조제3항. 농촌특화지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 농촌협약의 체결 등 중 ‘매년’의 주기. -/
abbrev annual16p2 (years : Nat) : Prop :=
  years = 1

/-- 제16조제3항. 농촌협약의 체결 등 중 ‘매년’의 주기. -/
abbrev annual16p3 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 농촌협약의 신청 중 ‘매년’의 주기. -/
abbrev annual17p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조제1항. 농촌협약의 평가 중 ‘매년’의 주기. -/
abbrev annual18p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조제1항제1호. 농촌협약의 변경 및 해약 중 ‘100분의 30 이상’. -/
abbrev ratio19p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제19조제1항제2호. 농촌협약의 변경 및 해약 중 ‘1년 이상’. -/
abbrev bound19p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제3항. 농촌협약의 변경 및 해약 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항제1호. 농촌협약의 변경 및 해약 중 ‘1년 이상’. -/
abbrev bound19p3i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제23조제2항. 주민협의회 중 ‘5명 이상 25명 이하’. -/
abbrev bound23p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 25

/-- 제26조제3항. 사업시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 농촌공간 재구조화 및 재생 사업계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems27p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제28조제2항. 사업계획의 승인 중 ‘20일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제28조제2항. 사업계획의 승인 중 ‘20일 이내’. -/
abbrev bound28p2n2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제31조제3항. 다른 법률의 인ㆍ허가 등의 의제 중 ‘20일 이내’. -/
abbrev bound31p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제31조제3항. 다른 법률의 인ㆍ허가 등의 의제 중 ‘20일 이내’. -/
abbrev bound31p3n2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제35조제5항. 농촌공간정책지원기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제5항제2호. 농촌공간정책지원기관 중 ‘1년 이상’. -/
abbrev bound35p5i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제41조제2항. 국유재산ㆍ공유재산 등의 처분 등 중 ‘20일 이내’. -/
abbrev bound41p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제41조제4항. 국유재산ㆍ공유재산 등의 처분 등 중 ‘20년 이내’. -/
abbrev bound41p4 (years : Nat) : Prop :=
  years ≤ 20

/-- 제45조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제45조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제46조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare46 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제47조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.RuralSpace
