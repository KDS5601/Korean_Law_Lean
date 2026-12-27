import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 병원체자원의 수집ㆍ관리 및 활용 촉진에 관한 법률 -/

namespace KoreanLaw.PathogenResources

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«병원체자원» : LegalTerm .pathogenResources :=
  ⟨"병원체자원", "제2조", "이 법에서 “병원체자원”이란 보건의료의 연구 또는 산업을 위하여 실제적이거나 잠재적인 가치가 있는 자원으로서 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 인간에게 감염병을 일으키는 세균, 진균, 바이러스, 원충 등의 병원체 및 관련 정보\n2. 병원체로부터 유래하여 자연적으로 존재하는 세포물질, 항원, 항체 등의 파생물질 및 관련 정보"⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«병원체자원심의위원회» : Institution .pathogenResources :=
  ⟨"병원체자원심의위원회", "제7조제1항", .required, "병원체자원의 수집ㆍ관리 및 활용에 관한 주요 사항을 심의하기 위하여 질병관리청장 소속으로 병원체자원심의위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제7조제5항. 설치 선언. -/
def «설치».«전문위원회» : Institution .pathogenResources :=
  ⟨"전문위원회", "제7조제5항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 위원회의 위원과 외부 전문가로 구성되는 분야별 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 병원체자원관리종합계획의 수립ㆍ시행 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제29조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
국가병원체자원은행 또는 전문은행에서 병원체자원의 수집ㆍ관리 및 활용 등의 업무에 종사하는 사람으로서 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제32조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제30조 또는 제31조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제1항. 병원체자원관리종합계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 병원체자원관리종합계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제1항. 국내 병원체자원 현황조사 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제3항. 국내 병원체자원 현황조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제3항. 병원체자원심의위원회 중 ‘15명 이내’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제7조제4항. 병원체자원심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제4항제2호. 병원체자원심의위원회 중 ‘2명 이상’. -/
abbrev bound7p4i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제9조제3항. 분야별병원체자원전문은행의 지정ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 지정의 취소 등 중 ‘60일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제14조제2항. 분양승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 분양승인 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항. 국외반출승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 국외반출승인 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제2항. 병원체자원 정보시스템의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제2항. 연차보고 중 각 호의 결합(모두). -/
abbrev allItems24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제27조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.PathogenResources
