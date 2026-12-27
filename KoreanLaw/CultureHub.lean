import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 아시아문화중심도시 조성에 관한 특별법 -/

namespace KoreanLaw.CultureHub

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«아시아문화중심도시» : LegalTerm .cultureHub :=
  ⟨"아시아문화중심도시", "제2조제1호", "“아시아문화중심도시”라 함은 아시아 각국과의 문화 교류를 통하여 아시아 문화의 연구ㆍ창조ㆍ교육 및 산업화 등 일련의 활동이 최대한 보장되도록 국가적 지원의 특례가 실시되는 지역적 단위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«조성사업» : LegalTerm .cultureHub :=
  ⟨"조성사업", "제2조제2호", "“조성사업”이라 함은 제5조의 규정에 따른 아시아문화중심도시 종합계획 및 제7조의 규정에 따른 연차별 실시계획에 따라 시행되는 사업을 말한다."⟩

/-- 제8조제4항. 설치 선언. -/
def «설치».«민자유치위원회» : Institution .cultureHub :=
  ⟨"민자유치위원회", "제8조제4항", .required, "민자유치추진계획을 심의하고 민자유치 활동을 지원하기 위하여 제9조의 규정에 따른 실시계획심의위원회 내에 민자유치위원회를 두며, 전남광주통합특별시장 소속 하에 민자유치본부를 설치할 수 있다."⟩

/-- 제8조제4항. 설치 선언. -/
def «설치».«민자유치본부» : Institution .cultureHub :=
  ⟨"민자유치본부", "제8조제4항", .optional, "민자유치추진계획을 심의하고 민자유치 활동을 지원하기 위하여 제9조의 규정에 따른 실시계획심의위원회 내에 민자유치위원회를 두며, 전남광주통합특별시장 소속 하에 민자유치본부를 설치할 수 있다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«실시계획심의위원회» : Institution .cultureHub :=
  ⟨"실시계획심의위원회", "제9조제1항", .required, "다음 각 호의 사항을 심의하고 아시아문화중심도시 조성사업을 효율적으로 추진하기 위하여 전남광주통합특별시장 소속 하에 실시계획심의위원회(이하 “심의위원회”라 한다)를 둔다.\n1. 연차별 실시계획의 심의에 관한 사항\n2. 제32조의 규정에 따른 조성사업 시행승인의 심의에 관한 사항\n3. 종합계획 및 연차별 실시계획에 대한 주민 의견 청취와 주민 참여에 관한 사항\n4. 그 밖에 조성사업에 필요한 사항으로서 조례로 정하는 사항"⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«국립아시아문화전당재단» : Institution .cultureHub :=
  ⟨"국립아시아문화전당재단", "제28조제1항", .required, "국가는 아시아 문화의 다양성과 창의성을 기반으로 하는 콘텐츠의 진흥ㆍ보급 및 이용 촉진과 국민의 문화향유 증진을 위하여 국립아시아문화전당재단(이하 “문화재단”이라 한다)을 설립한다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«아시아문화중심도시 조성위원회» : Institution .cultureHub :=
  ⟨"아시아문화중심도시 조성위원회", "제29조제1항", .required, "아시아문화중심도시 조성에 관한 다음 각 호의 중요 사항을 심의하기 위하여 대통령 소속하에 아시아문화중심도시 조성위원회(이하 “조성위원회”라 한다)를 둔다.\n1. 아시아문화중심도시 조성의 기본방향 및 제도에 관한 사항\n2. 종합계획의 수립 및 변경에 관한 사항\n3. 아시아문화중심도시 조성에 필요한 인력 양성 및 국제협력에 관한 사항\n4. 아시아문화중심도시 조성에 필요한 중요 시설의 건립 및 운영에 관한 사항\n5. 소요재원의 조달 및 추진상황의 점검ㆍ평가에 관한 사항\n6. 아시아문화중심도시 조성을 위한 관련 부처ㆍ부문간의 협조 및 지원에 관한 사항\n7. 제16조의 규정에 따른 투자진흥지구 지정 및 제17조의 규정에 따른 투자진흥지구 지정 해제에 관한 사항\n8. 그 밖에 위원장이 필요하다고 인정하여 회의에 부치는 사항"⟩

/-- 제29조제7항. 설치 선언. -/
def «설치».«소위원회» : Institution .cultureHub :=
  ⟨"소위원회", "제29조제7항", .optional, "조성위원회의 업무를 효율적으로 수행하기 위하여 필요한 경우에는 소위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 종합계획에 따른 부처별 지원계획 수립ㆍ시행. 해당 협조요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제9조제4항. 실시계획심의위원회의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제53조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제52조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p3 (years : Nat) : Prop :=
  years = 5

/-- 제7조제1항. 연차별 실시계획 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제4항. 연차별 실시계획 중 ‘매년’의 주기. -/
abbrev annual7p4 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 실시계획심의위원회 중 ‘20인 이내’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제9조제3항. 실시계획심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제4항. 실시계획심의위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes9p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제13조제2항. 시민문화교육 활성화 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제14조제2항. 전문인력의 양성 등 중 각 호의 결합(모두). -/
abbrev allItems14p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제15조제4항. 문화산업 등의 기반조성 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제5항. 문화산업 등의 기반조성 중 ‘3년 이내’. -/
abbrev bound15p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조제1항. 투자진흥지구의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 아시아문화산업 투자조합의 결성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제2항. 아시아문화중심도시 조성위원회 중 ‘30인 이내’. -/
abbrev bound29p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제29조제6항. 아시아문화중심도시 조성위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes29p6 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제32조제5항. 조성사업의 시행승인 등 중 ‘2년 이내’. -/
abbrev bound32p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제5항. 조성사업의 시행승인 등 중 ‘1년 이내’. -/
abbrev bound32p5n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제2항. 사업시행자 지정 중 ‘2년 이내’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual47 (years : Nat) : Prop :=
  years = 1

/-- 제49조제3항. 「행정절차법」의 적용 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제52조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제52조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound52p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제53조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare53 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제54조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CultureHub
