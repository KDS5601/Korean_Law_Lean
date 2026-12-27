import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 곤충산업의 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.InsectIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«곤충» : LegalTerm .insectIndustry :=
  ⟨"곤충", "제2조제1호", "“곤충”이란 사슴벌레, 장수풍뎅이, 반딧불이, 동애등에, 꽃무지, 뒤영벌, 그 밖에 농림축산식품부령으로 정하는 동물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«곤충산업» : LegalTerm .insectIndustry :=
  ⟨"곤충산업", "제2조제2호", "“곤충산업”이란 곤충과 관련된 재화 또는 용역을 제공하는 업(業)으로서 다음 각 목에 해당하는 것을 말한다.\n가. 곤충생산업: 판매를 목적으로 곤충을 사육하거나 곤충의 산물 또는 부산물을 생산하는 영업\n나. 곤충가공업: 곤충, 곤충의 산물 또는 부산물을 직접 원료 또는 재료로 하여 가공하는 영업\n다. 곤충유통업: 곤충, 곤충의 산물 또는 부산물의 도매ㆍ소매 및 이를 경영하기 위한 보관ㆍ배송ㆍ포장과 이와 관련된 정보ㆍ용역의 제공 등을 목적으로 하는 영업\n라. 그 밖에 곤충과 관련하여 대통령령으로 정하는 영업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«곤충농가» : LegalTerm .insectIndustry :=
  ⟨"곤충농가", "제2조제3호", "“곤충농가”란 곤충산업을 하는 농가를 말한다."⟩

/-- 제13조의2제1항. 설치 선언. -/
def «설치».«지역곤충자원산업화지원센터» : Institution .insectIndustry :=
  ⟨"지역곤충자원산업화지원센터", "제13조의2제1항", .optional, "지방자치단체의 장은 제13조제1항 각 호의 사업을 효율적으로 수행하기 위하여 지역별 특성에 따른 지역곤충자원산업화지원센터(이하 이 조에서 “센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

/-- 제14조의2제1항. 설치 선언. -/
def «설치».«곤충종자보급센터» : Institution .insectIndustry :=
  ⟨"곤충종자보급센터", "제14조의2제1항", .optional, "지방자치단체의 장은 우수한 곤충종자의 개발ㆍ보급을 통한 곤충산업의 경쟁력을 강화하기 위하여 곤충종자보급센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 종합계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제6조제3항. 실태조사 등. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제15조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
농림축산식품부장관이 제15조제2항에 따라 위탁한 업무에 종사하는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제5항. 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p5 (years : Nat) : Prop :=
  years = 1

/-- 제5조제6항. 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p6 (years : Nat) : Prop :=
  years = 1

/-- 제5조제7항. 종합계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제3항. 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조의2제1항. 곤충의 날 중 ‘매년’의 주기. -/
abbrev annual7s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제3항. 곤충산업에 종사하는 자의 신고 등 중 ‘5일 이내’. -/
abbrev bound12p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제12조의2제1항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제16조제2항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount16p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제17조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 과태료 중 ‘30만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 300000

end KoreanLaw.InsectIndustry
