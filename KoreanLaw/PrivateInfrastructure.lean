import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사회기반시설에 대한 민간투자법 -/

namespace KoreanLaw.PrivateInfrastructure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사회기반시설» : LegalTerm .privateInfrastructure :=
  ⟨"사회기반시설", "제2조제1호", "“사회기반시설”이란 각종 생산활동의 기반이 되는 시설, 해당 시설의 효용을 증진시키거나 이용자의 편의를 도모하는 시설 및 국민생활의 편익을 증진시키는 시설로서, 다음 각 목의 어느 하나에 해당하는 시설을 말한다.\n가. 도로, 철도, 항만, 하수도, 하수ㆍ분뇨ㆍ폐기물처리시설, 재이용시설 등 경제활동의 기반이 되는 시설\n나. 유치원, 학교, 도서관, 과학관, 복합문화시설, 공공보건의료시설 등 사회서비스의 제공을 위하여 필요한 시설\n다. 공공청사, 보훈시설, 방재시설, 병영시설 등 국가 또는 지방자치단체의 업무수행을 위하여 필요한 공용시설 또는 생활체육시설, 휴양시설 등 일반 공중의 이용을 위하여 제공하는 공공용 시설"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사회기반시설사업» : LegalTerm .privateInfrastructure :=
  ⟨"사회기반시설사업", "제2조제3호", "“사회기반시설사업”이란 사회기반시설의 신설ㆍ증설ㆍ개량 또는 운영에 관한 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«귀속시설» : LegalTerm .privateInfrastructure :=
  ⟨"귀속시설", "제2조제4호", "“귀속시설”이란 제4조 각 호(같은 조 제4호는 제외한다)에 따라 소유권을 국가 또는 지방자치단체에 이전하는 방식으로 추진되는 사회기반시설을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«주무관청» : LegalTerm .privateInfrastructure :=
  ⟨"주무관청", "제2조제5호", "“주무관청”이란 관계 법령에 따라 해당 사회기반시설사업의 업무를 관장하는 행정기관의 장을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«민간투자사업» : LegalTerm .privateInfrastructure :=
  ⟨"민간투자사업", "제2조제6호", "“민간투자사업”이란 제9조에 따라 민간부문이 제안하는 사업 또는 제10조에 따른 민간투자시설사업기본계획에 따라 제8호에 따른 사업시행자가 시행하는 사회기반시설사업을 말한다. 다만, 「국가재정법」 제23조에 따른 계속비에 의한 정부발주사업 중 초과시공(국가와 계약상대자가 미리 협의한 한도액 범위에서 해당 연도 사업비를 초과하여 시공하는 것을 말한다. 이하 같다)되는 부분은 민간투자사업으로 본다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«실시협약» : LegalTerm .privateInfrastructure :=
  ⟨"실시협약", "제2조제7호", "“실시협약”이란 이 법에 따라 주무관청과 민간투자사업을 시행하려는 자 간에 사업시행의 조건 등에 관하여 체결하는 계약을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«사업시행자» : LegalTerm .privateInfrastructure :=
  ⟨"사업시행자", "제2조제8호", "“사업시행자”란 공공부문 외의 자로서 이 법에 따라 사업시행자의 지정을 받아 민간투자사업을 시행하는 법인을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«부대사업» : LegalTerm .privateInfrastructure :=
  ⟨"부대사업", "제2조제9호", "“부대사업”이란 사업시행자가 민간투자사업과 연계하여 시행하는 제21조제1항 각 호의 사업을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«사용료» : LegalTerm .privateInfrastructure :=
  ⟨"사용료", "제2조제10호", "“사용료”란 사용료ㆍ이용료ㆍ요금 등의 명칭에 상관없이 사회기반시설의 이용자가 해당 시설의 사업시행자에게 시설을 이용하는 대가로 지불하는 금액을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«공공부문» : LegalTerm .privateInfrastructure :=
  ⟨"공공부문", "제2조제11호", "“공공부문”이란 국가 및 지방자치단체와 다음 각 목의 어느 하나에 해당하는 법인을 말한다.\n가. 「공공기관의 운영에 관한 법률」에 따른 공공기관 중 재정경제부장관이 지정하는 기관\n나. 특별법에 따라 설립된 각종 공사 또는 공단"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«민간부문» : LegalTerm .privateInfrastructure :=
  ⟨"민간부문", "제2조제12호", "“민간부문”이란 공공부문 외의 법인(외국법인과 제13호에 따른 민관합동법인을 포함한다)을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«민관합동법인» : LegalTerm .privateInfrastructure :=
  ⟨"민관합동법인", "제2조제13호", "“민관합동법인”이란 공공부문과 민간부문이 공동으로 출자하여 설립하는 법인으로서 제8호에 따른 사업시행자를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«관계법률» : LegalTerm .privateInfrastructure :=
  ⟨"관계법률", "제2조제14호", "“관계법률”이란 사회기반시설사업을 시행할 때 민간투자사업과 관련된 법률 및 다음 각 목에 해당하는 법률을 말한다.\n가. 「유료도로법」\n나. 「철도의 건설 및 철도시설 유지관리에 관한 법률」\n다. 삭제\n라. 「전기통신사업법」\n마. 「전파법」\n바. 「학교시설사업 촉진법」\n사. 「주택법」\n아. 「국토의 계획 및 이용에 관한 법률」\n자. 「산림자원의 조성 및 관리에 관한 법률」\n차. 「산지관리법」\n카. 「국유림의 경영 및 관리에 관한 법률」"⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«다른 법률» : LegalTerm .privateInfrastructure :=
  ⟨"다른 법률", "제2조제15호", "“다른 법률”이란 사업시행자가 민간투자사업을 추진할 때 관계법률에서 인가ㆍ허가 등을 받은 것으로 보는 인가ㆍ허가 등의 사항을 규정한 법률을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«국유ㆍ공유재산» : LegalTerm .privateInfrastructure :=
  ⟨"국유ㆍ공유재산", "제2조제16호", "“국유ㆍ공유재산”이란 「국유재산법」 또는 「공유재산 및 물품 관리법」에 따라 국가 또는 지방자치단체의 소유로 된 재산을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .privateInfrastructure :=
  ⟨"금융회사등", "제2조제17호", "“금융회사등”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「은행법」에 따른 인가를 받아 설립된 은행\n나. 삭제\n다. 「한국산업은행법」에 따른 한국산업은행\n라. 「한국수출입은행법」에 따른 한국수출입은행\n마. 「중소기업은행법」에 따른 중소기업은행\n바. 「자본시장과 금융투자업에 관한 법률」에 따른 신탁업자 및 종합금융회사\n사. 「보험업법」에 따른 보험회사\n아. 「농업협동조합법」에 따라 설립된 농업협동조합중앙회의 상호금융 부문과 농협은행\n자. 「수산업협동조합법」에 따른 중앙회 및 수협은행\n차. 「여신전문금융업법」에 따른 여신전문금융회사\n카. 제41조에 따른 투융자집합투자기구\n타. 기업에 자금을 융통하는 것을 업(業)으로 하는 자로서 대통령령으로 정하는 자"⟩

/-- 제5조. 설치 선언. -/
def «설치».«민간투자사업심의위원회» : Institution .privateInfrastructure :=
  ⟨"민간투자사업심의위원회", "제5조", .required, "민간투자사업에 관한 다음 각 호의 사항을 심의하기 위하여 기획예산처장관 소속으로 민간투자사업심의위원회(이하 “심의위원회”라 한다)를 둔다.\n1. 사회기반시설에 대한 민간투자와 관련된 주요 정책의 수립에 관한 사항\n1의2. 제2조제1호에 따른 민간투자사업대상시설의 적정성에 관한 사항\n2. 제7조에 따른 민간투자사업기본계획의 수립 및 변경에 관한 사항\n3. 제8조의2에 따른 민간투자대상사업의 지정에 관한 사항\n4. 제10조제2항 본문에 따른 시설사업기본계획의 수립 및 변경에 관한 사항\n5. 제13조에 따른 사업시행자의 지정에 관한 사항\n6. 제21조제5항에 따른 부대사업의 시행에 관한 사항\n7. 제47조제1항 후단에 따른 공익을 위한 처분에 관한 사항\n8. 제50조에 따른 대상사업의 지정취소에 관한 사항\n9. 제51조의2제3항에 따른 민간투자사업에 대한 종합평가\n10. 그 밖에 민간투자사업을 원활하게 추진하기 위하여 기획예산처장관이 심의위원회의 회의에 부치는 사항"⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«사회기반시설에 대한 공공투자관리센터» : Institution .privateInfrastructure :=
  ⟨"사회기반시설에 대한 공공투자관리센터", "제23조제1항", .required, "대상사업의 검토, 사업타당성의 분석, 사업계획의 평가 등 대통령령으로 정하는 지원업무를 종합적으로 수행하기 위하여 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 별표에 따른 한국개발연구원의 부설로 사회기반시설에 대한 공공투자관리센터(이하 “공공투자관리센터”라 한다)를 둔다."⟩

/-- 제44조의3제1항. 설치 선언. -/
def «설치».«민간투자사업분쟁조정위원회» : Institution .privateInfrastructure :=
  ⟨"민간투자사업분쟁조정위원회", "제44조의3제1항", .required, "기획예산처장관은 민간투자사업에 관한 분쟁조정 신청이 있는 경우 지체 없이 민간투자사업분쟁조정위원회(이하 “분쟁조정위원회”라 한다)를 구성ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제41조제5항. 투융자집합투자기구 이외의 자가 투융자집합투자기구, 투융자회사, 투융자신탁 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제61조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
심의위원회 및 분쟁조정위원회의 위원 중 공무원이 아닌 위원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제64조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제62조 또는 제63조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 민간투자사업의 추진방식 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조제1항. 심의위원회의 구성ㆍ운영 중 ‘8명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 8

/-- 제7조의2제2항. 민간투자사업의 총한도액등 국회 의결 중 ‘100분의 20 이내’. -/
abbrev ratio7s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제7조의3제2항. 총한도액 변경 중 ‘100분의 20 이내’. -/
abbrev ratio7s3p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제8조. 민간투자사업기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems8 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제10조제1항. 민간투자시설사업기본계획의 수립 및 고시 등 중 ‘1년 이내’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제4항. 민간투자시설사업기본계획의 수립 및 고시 등 중 ‘6개월 이내’. -/
abbrev bound10p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항. 시설사업기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems11p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제17조제3항. 다른 법률에 따른 인가ㆍ허가 등의 의제 중 ‘20일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제21조제1항. 부대사업의 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제21조제10항. 부대사업의 시행 중 ‘30일 이내’. -/
abbrev bound21p10 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조의2제1항. 임대형 민자사업 정부지급금추계서의 작성 중 ‘매년’의 주기. -/
abbrev annual24s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제25조제3항. 시설사용 내용 중 ‘50년 이내’. -/
abbrev bound25p3 (years : Nat) : Prop :=
  years ≤ 50

/-- 제33조제4항. 기금의 회계 및 결산 등 중 ‘2개월 이내’. -/
abbrev bound33p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제35조제3항. 보증관계의 성립 중 ‘60일 이내’. -/
abbrev bound35p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제37조. 통지의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제40조제2항. 구상권 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제1항. 자산운용의 범위 중 ‘100분의 10 이내’. -/
abbrev ratio43p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제44조의2제1항. 이의신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조의2제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound44s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제44조의2제2항. 이의신청 중 ‘10일 이내’. -/
abbrev bound44s2p2n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제44조의2제3항. 이의신청 중 ‘10일 이내’. -/
abbrev bound44s2p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제44조의2제4항. 이의신청 중 ‘15일 이내’. -/
abbrev bound44s2p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제44조의4제1항. 분쟁조정위원회의 구성 중 ‘9명 이내’. -/
abbrev bound44s4p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제44조의4제2항. 분쟁조정위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의4제2항제1호. 분쟁조정위원회의 구성 중 ‘5년 이상’. -/
abbrev bound44s4p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제44조의4제2항제2호. 분쟁조정위원회의 구성 중 ‘5년 이상’. -/
abbrev bound44s4p2i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제44조의7제1항. 처리기간 중 ‘90일 이내’. -/
abbrev bound44s7p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제44조의10제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound44s10p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제46조. 법령 위반 등에 대한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제1항. 공익을 위한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제1항. 대상사업의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조의2제1항. 민간투자사업 추진실적 등의 제출 및 평가 중 ‘매년’의 주기. -/
abbrev annual51s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제51조의2제2항. 민간투자사업 추진실적 등의 제출 및 평가 중 ‘매년’의 주기. -/
abbrev annual51s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제62조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제62조. 벌칙 중 ‘3년 이하’. -/
abbrev bound62 (years : Nat) : Prop :=
  years ≤ 3

/-- 제62조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제63조. 벌칙 중 ‘1년 이하’. -/
abbrev bound63 (years : Nat) : Prop :=
  years ≤ 1

/-- 제63조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제64조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare64 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제65조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제65조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.PrivateInfrastructure
