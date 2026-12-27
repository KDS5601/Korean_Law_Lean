import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고도 보존 및 육성에 관한 특별법 -/

namespace KoreanLaw.AncientCapitals

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«고도» : LegalTerm .ancientCapitals :=
  ⟨"고도", "제2조제1호", "“고도”란 과거 우리 민족의 정치ㆍ문화의 중심지로서 역사상 중요한 의미를 지닌 경주ㆍ부여ㆍ공주ㆍ익산, 그 밖에 제7조의 절차를 거쳐 대통령령으로 정하는 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«고도의 역사문화환경» : LegalTerm .ancientCapitals :=
  ⟨"고도의 역사문화환경", "제2조제2호", "“고도의 역사문화환경”이란 고도의 생성ㆍ발전 과정의 배경이 되는 자연환경과 역사적 의의를 갖는 유형ㆍ무형의 문화유산 등 고도를 구성하고 있는 모든 요소를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«고도보존육성사업» : LegalTerm .ancientCapitals :=
  ⟨"고도보존육성사업", "제2조제3호", "“고도보존육성사업”이란 제8조에 따른 고도보존육성기본계획에 따라 시행하는 사업(이하 “보존육성사업”이라 한다)을 말한다. 다만, 주민지원사업은 제외한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«주민지원사업» : LegalTerm .ancientCapitals :=
  ⟨"주민지원사업", "제2조제4호", "“주민지원사업”이란 제8조에 따른 고도보존육성기본계획에 따라 제10조에 따른 지정지구에 거주하는 주민의 생활환경을 개선하고 복리를 증진하기 위하여 시행하는 사업을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«고도보존육성중앙심의위원회» : Institution .ancientCapitals :=
  ⟨"고도보존육성중앙심의위원회", "제5조제1항", .required, "다음 각 호의 사항을 심의하고 보존육성사업과 주민지원사업을 효율적으로 추진하기 위하여 국가유산청에 고도보존육성중앙심의위원회(이하 “중앙심의위원회”라 한다)를 둔다.\n1. 제7조에 따른 고도의 지정에 관한 사항\n2. 제8조에 따른 고도보존육성기본계획에 관한 사항\n3. 제10조에 따른 지구의 지정ㆍ해제 또는 변경에 관한 사항\n4. 제11조제1항에 따른 역사문화환경 특별보존지구에서의 행위 허가에 관한 사항\n5. 제15조에 따른 사업시행자 지정에 관한 사항\n6. 그 밖에 보존육성사업과 주민지원사업에 필요한 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제5조의2제1항. 설치 선언. -/
def «설치».«고도보존육성지역심의위원회» : Institution .ancientCapitals :=
  ⟨"고도보존육성지역심의위원회", "제5조의2제1항", .required, "고도의 보존ㆍ육성에 관한 다음 각 호의 사항을 심의하기 위하여 해당 특별자치시ㆍ특별자치도 또는 시ㆍ군ㆍ구(자치구를 말한다. 이하 같다)에 고도보존육성지역심의위원회(이하 “지역심의위원회”라 한다)를 둔다.\n1. 제8조의2제1항에 따른 고도보존육성시행계획에 관한 사항\n2. 제11조제3항에 따른 역사문화환경 보존육성지구에서의 행위 허가에 관한 사항\n3. 그 밖에 고도의 역사문화환경 보존ㆍ육성 및 주민지원을 위하여 필요하다고 인정하여 조례로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제25조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
중앙심의위원회 위원 및 지역심의위원회 위원 중에서 공무원이 아닌 위원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제27조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제26조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 고도보존육성중앙심의위원회 중 ‘20명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제5조제4항. 고도보존육성중앙심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제4항제3호. 고도보존육성중앙심의위원회 중 ‘2명 이상’. -/
abbrev bound5p4i3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제5조제4항제4호. 고도보존육성중앙심의위원회 중 ‘2명 이상’. -/
abbrev bound5p4i4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제5조의2제2항. 고도보존육성지역심의위원회 중 ‘15명 이내’. -/
abbrev bound5s2p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제5조의2제3항제1호. 고도보존육성지역심의위원회 중 ‘2명 이내’. -/
abbrev bound5s2p3i1 (people : Nat) : Prop :=
  people ≤ 2

/-- 제5조의2제3항제2호. 고도보존육성지역심의위원회 중 ‘4명 이내’. -/
abbrev bound5s2p3i2 (people : Nat) : Prop :=
  people ≤ 4

/-- 제5조의2제3항제3호. 고도보존육성지역심의위원회 중 ‘3명 이내’. -/
abbrev bound5s2p3i3 (people : Nat) : Prop :=
  people ≤ 3

/-- 제5조의3. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s3 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제2항. 고도보존육성기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제9조제1항. 주민 등의 의견청취 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 지정지구에서의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제3항. 지정지구에서의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제6항. 지정지구에서의 행위제한 중 ‘30일 이내’. -/
abbrev bound11p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제7항. 지정지구에서의 행위제한 중 ‘15일 이내’. -/
abbrev bound11p7 (days : Nat) : Prop :=
  days ≤ 15

/-- 제13조. 허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 행정 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 토지ㆍ건물 등에 관한 매수 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의3. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle25s3 (years : Nat) : Prop :=
  years = 3

/-- 제26조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제26조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound26p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.AncientCapitals
