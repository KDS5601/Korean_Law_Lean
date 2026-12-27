import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 발명진흥법 -/

namespace KoreanLaw.Inventions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«발명» : LegalTerm .inventions :=
  ⟨"발명", "제2조제1호", "“발명”이란 「특허법」ㆍ「실용신안법」 또는 「디자인보호법」에 따라 보호 대상이 되는 발명, 고안 및 창작을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«직무발명» : LegalTerm .inventions :=
  ⟨"직무발명", "제2조제2호", "“직무발명”이란 종업원, 법인의 임원 또는 공무원(이하 “종업원등”이라 한다)이 그 직무에 관하여 발명한 것이 성질상 사용자ㆍ법인 또는 국가나 지방자치단체(이하 “사용자등”이라 한다)의 업무 범위에 속하고 그 발명을 하게 된 행위가 종업원등의 현재 또는 과거의 직무에 속하는 발명을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«개인발명가» : LegalTerm .inventions :=
  ⟨"개인발명가", "제2조제3호", "“개인발명가”란 직무발명 외의 발명을 한 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«산업재산권» : LegalTerm .inventions :=
  ⟨"산업재산권", "제2조제4호", "“산업재산권”이란 「특허법」ㆍ「실용신안법」ㆍ「디자인보호법」 또는 「상표법」에 따라 등록된 특허권, 실용신안권, 디자인권 및 상표권을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«특허관리전담부서» : LegalTerm .inventions :=
  ⟨"특허관리전담부서", "제2조제5호", "“특허관리전담부서”란 사용자등에서 산업재산권에 관한 기획, 조사 및 관리 등의 업무를 담당하는 부서를 말한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«공익변리사» : LegalTerm .inventions :=
  ⟨"공익변리사", "제2조제5호의2", "“공익변리사”란 제26조의2에 따라 설치된 공익변리사 특허상담센터에서 업무를 수행하는 변리사를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«산업재산권 서비스업» : LegalTerm .inventions :=
  ⟨"산업재산권 서비스업", "제2조제9호", "“산업재산권 서비스업”이란 산업재산권의 창출ㆍ보호ㆍ활용을 지원하는 다음 각 목의 서비스업을 말한다.\n가. 산업재산권에 관한 정보를 수집ㆍ분석ㆍ가공ㆍ번역ㆍ유통 또는 관리하거나 이와 관련한 소프트웨어 또는 시스템을 개발하거나 구축하는 업\n나. 「변리사법」 제2조에서 규정하는 업\n다. 산업재산권의 경제적 가치 및 기술적 우수성을 가액(價額)ㆍ등급 또는 점수 등으로 평가하는 업\n라. 산업재산권의 양도 또는 실시권의 설정ㆍ허락 등 산업재산권의 거래행위를 중개ㆍ알선하는 업\n마. 그 밖에 대통령령으로 정하는 업"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«산업재산권 서비스사업자» : LegalTerm .inventions :=
  ⟨"산업재산권 서비스사업자", "제2조제10호", "“산업재산권 서비스사업자”란 산업재산권 서비스업을 영위하는 자를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«발명 등의 평가» : LegalTerm .inventions :=
  ⟨"발명 등의 평가", "제2조제11호", "“발명 등의 평가”란 다음 각 목의 어느 하나에 해당하는 것에 대한 현재 또는 장래의 경제적 가치를 가액ㆍ등급 또는 점수 등으로 표시하는 것을 말한다.\n가. 국내 또는 해외에 출원 중이거나 등록된 발명 및 「상표법」 제2조제1항제1호에 따른 상표(이하 “상표”라 한다)\n나. 「부정경쟁방지 및 영업비밀보호에 관한 법률」 제2조제2호에 따른 영업비밀(이하 “영업비밀”이라 한다)\n다. 「반도체집적회로의 배치설계에 관한 법률」 제2조제2호에 따른 배치설계(이하 “배치설계”라 한다)"⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«직무발명심의위원회» : Institution .inventions :=
  ⟨"직무발명심의위원회", "제17조제1항", .optional, "사용자등은 종업원등의 직무발명에 관한 다음 각 호의 사항을 심의하기 위하여 직무발명심의위원회(이하 “심의위원회”라 한다)를 설치ㆍ운영할 수 있다.\n1. 직무발명에 관한 규정의 작성ㆍ변경 및 운용에 관한 사항\n2. 직무발명에 대한 권리 및 보상 등에 관한 종업원등과 사용자등의 이견 조정에 관한 사항\n3. 그 밖에 직무발명과 관련하여 필요한 사항"⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«지역지식재산센터» : Institution .inventions :=
  ⟨"지역지식재산센터", "제23조제1항", .optional, "지역 중소기업과 주민의 산업재산권에 관한 인식을 제고하고 산업재산권의 창출ㆍ보호 및 활용을 지원하기 위하여 지역별로 지역지식재산센터를 둘 수 있다."⟩

/-- 제26조의2제1항. 설치 선언. -/
def «설치».«공익변리사 특허상담센터» : Institution .inventions :=
  ⟨"공익변리사 특허상담센터", "제26조의2제1항", .required, "지식재산처장은 사회적 약자에 대한 특허 관련 상담 등 무료 변리서비스를 제공하기 위하여 공익변리사 특허상담센터(이하 “상담센터”라 한다)를 설치한다."⟩

/-- 제31조의6제1항. 설치 선언. -/
def «설치».«평가관리센터» : Institution .inventions :=
  ⟨"평가관리센터", "제31조의6제1항", .required, "발명 등의 평가에 대한 조사ㆍ관리 등 평가의 신뢰성을 제고하기 위한 업무를 체계적으로 추진하기 위하여 평가관리센터를 둔다."⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«특허기술사업화지원센터» : Institution .inventions :=
  ⟨"특허기술사업화지원센터", "제34조제1항", .required, "다음 각 호의 어느 하나에 해당하는 발명 등의 관련 기술(이하 이 조에서 “특허기술”이라 한다) 및 상표의 사업화 또는 활용을 지원하는 업무를 수행하기 위하여 특허기술사업화지원센터(이하 “사업화지원센터”라 한다)를 둔다.\n1. 국내 또는 해외에 출원 중이거나 등록된 발명\n2. 영업비밀\n3. 배치설계"⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«산업재산권분쟁조정위원회» : Institution .inventions :=
  ⟨"산업재산권분쟁조정위원회", "제41조제1항", .required, "다음 각 호의 사항과 관련된 분쟁(이하 “분쟁”이라 한다)을 심의ㆍ조정하기 위하여 산업재산권분쟁조정위원회(이하 “위원회”라 한다)를 둔다.\n1. 산업재산권(산업재산권 출원을 포함한다)\n2. 직무발명\n3. 영업비밀\n4. 「부정경쟁방지 및 영업비밀보호에 관한 법률」 제2조제1호에 따른 부정경쟁행위(이하 “부정경쟁행위”라 한다)\n5. 「반도체집적회로의 배치설계에 관한 법률」 제2조제5호에 따른 배치설계권, 같은 법 제11조에 따른 전용이용권 및 같은 법 제12조에 따른 통상이용권\n6. 다른 법령에서 위원회의 심의를 거치도록 한 사항"⟩

/-- 제50조의3제1항. 설치 선언. -/
def «설치».«해외산업재산권센터» : Institution .inventions :=
  ⟨"해외산업재산권센터", "제50조의3제1항", .optional, "해외에서 수출기업의 산업재산권 확보, 활용 및 보호 등을 지원하기 위하여 해외산업재산권센터를 둘 수 있다."⟩

/-- 제51조제1항. 설치 선언. -/
def «설치».«한국지식재산연구원» : Institution .inventions :=
  ⟨"한국지식재산연구원", "제51조제1항", .required, "정부는 지식재산권에 관련된 국내외 분쟁에 대한 효율적인 대응방안을 세우고 국내외 지식재산권의 동향 분석과 신지식재산권 분야에 대한 연구를 하기 위하여 한국지식재산연구원(이하 “연구원”이라 한다)을 설립한다."⟩

/-- 제52조제1항. 설치 선언. -/
def «설치».«한국발명진흥회» : Institution .inventions :=
  ⟨"한국발명진흥회", "제52조제1항", .required, "발명진흥사업을 체계적, 효율적으로 추진하고 발명가의 이익 증진을 도모할 수 있는 사업을 하기 위하여 한국발명진흥회를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조. 직무발명 완성 시 지체 없는 서면 통지와 공동발명자의 공동 통지. -/
abbrev notification (inventors : Nat) (prompt written electronic jointNotice : Prop) : Prop :=
  0 < inventors ∧ prompt ∧ (written ∨ electronic) ∧ (2 ≤ inventors → jointNotice)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 발명진흥종합시책 중 ‘매년’의 주기. -/
abbrev annual3p1 (years : Nat) : Prop :=
  years = 1

/-- 제3조제2항. 발명진흥종합시책 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제4조제1항. 발명진흥보조금의 지급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조. 발명의 날 중 ‘매년’의 주기. -/
abbrev annual5 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 여성 발명 활동의 촉진 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제8조의2제2항. 사회적 약자의 발명 활동 촉진 중 각 호의 결합(모두). -/
abbrev allItems8s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제11조제2항. 직무발명보상제도의 실시와 지원시책 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제11조의2제4항. 직무발명보상 우수기업 인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조. 직무발명 완성사실의 통지 중 ‘2명 이상’. -/
abbrev bound12 (people : Nat) : Prop :=
  people ≥ 2

/-- 제16조의2제6항. 승계한 권리의 포기 및 종업원등의 양수 중 ‘2명 이상’. -/
abbrev bound16s2p6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제1항. 직무발명 관련 분쟁의 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제18조제2항. 직무발명 관련 분쟁의 조정 등 중 ‘30일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제2항. 직무발명 관련 분쟁의 조정 등 중 ‘30일 이내’. -/
abbrev bound18p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제3항. 직무발명 관련 분쟁의 조정 등 중 ‘60일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제18조제3항. 직무발명 관련 분쟁의 조정 등 중 ‘1명 이상’. -/
abbrev bound18p3n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제20조의6제1항. 산업재산권 활동 등에 대한 실태조사 중 ‘매년’의 주기. -/
abbrev annual20s6p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제8항. 지역지식재산센터 중 ‘3개월 이내’. -/
abbrev bound23p8 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조제10항. 지역지식재산센터 중 ‘매년’의 주기. -/
abbrev annual23p10 (years : Nat) : Prop :=
  years = 1

/-- 제24조제1항. 지역지식재산센터의 등록말소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제1항. 지역지식재산센터의 등록말소 등 중 ‘6개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제1항제5호. 지역지식재산센터의 등록말소 등 중 ‘3년이내’. -/
abbrev bound24p1i5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조제2항. 선행기술 조사 중 각 호의 결합(모두). -/
abbrev allItems25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제26조제2항. 특허관리전담부서 설치 중 각 호의 결합(모두). -/
abbrev allItems26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제26조의2제3항. 공익변리사 특허상담센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제1항. 평가기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 평가기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound31p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조의4제1항. 발명 등의 평가에 대한 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조의3제1항. 담보 산업재산권 매입ㆍ활용사업에 필요한 자금의 조성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 특허기술사업화지원센터의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조의2. 우수 발명품의 홍보 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의2제1항. 육성시책의 수립 및 시행 중 ‘매년’의 주기. -/
abbrev annual40s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제40조의2제2항. 육성시책의 수립 및 시행 중 각 호의 결합(모두). -/
abbrev allItems40s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제40조의3제4항. 산업재산권 서비스업의 경쟁력 강화 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의3제4항. 산업재산권 서비스업의 경쟁력 강화 중 ‘6개월 이내’. -/
abbrev bound40s3p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제40조의7제2항. 산업재산권 서비스업 전문회사 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제2항. 산업재산권분쟁조정위원회 중 ‘15명 이상 100명 이하’. -/
abbrev bound41p2 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 100

/-- 제41조제3항. 산업재산권분쟁조정위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조제5항. 산업재산권분쟁조정위원회 중 ‘15명 이상’. -/
abbrev bound41p5 (people : Nat) : Prop :=
  people ≥ 15

/-- 제41조의2제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제41조의3. 위원의 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조. 조정부 중 ‘3명 이내’. -/
abbrev bound42 (people : Nat) : Prop :=
  people ≤ 3

/-- 제43조제3항. 조정의 신청 등 중 ‘3개월 이내’. -/
abbrev bound43p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조의2제1항. 조정신청을 할 수 있는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p1 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제46조의2제1항. 조정의 거부 및 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제2항. 소멸시효의 중단 등 중 ‘1개월 이내’. -/
abbrev bound47p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제50조제2항. 산업재산권의 공유 및 상호사용 촉진 중 각 호의 결합(모두). -/
abbrev allItems50p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제51조제6항. 한국지식재산연구원 중 각 호의 결합(모두). -/
abbrev allItems51p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제57조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle57s2 (years : Nat) : Prop :=
  years = 3

/-- 제58조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제58조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제58조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound58p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount58p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제58조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound58p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount58p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제58조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare58s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제60조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6

/-- 제60조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조제2항. 과태료 중 ‘150만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 1500000

end KoreanLaw.Inventions
