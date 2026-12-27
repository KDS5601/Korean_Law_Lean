import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 유전자원의 접근ㆍ이용 및 이익 공유에 관한 법률 -/

namespace KoreanLaw.GeneticResources

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«유전자원» : LegalTerm .geneticResources :=
  ⟨"유전자원", "제2조제1호", "\"유전자원\"이란 「생물다양성 보전 및 이용에 관한 법률」 제2조제4호의 유전자원을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전통지식» : LegalTerm .geneticResources :=
  ⟨"전통지식", "제2조제2호", "\"전통지식\"이란 유전자원의 보전과 지속가능한 이용에 적합한 전통적인 생활양식을 유지하여 온 개인 또는 지역사회의 지식, 기술 및 관행(慣行) 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«접근» : LegalTerm .geneticResources :=
  ⟨"접근", "제2조제3호", "\"접근\"이란 유전자원의 표본 또는 실물을 획득하거나, 유전자원 및 이와 관련된 전통지식(이하 \"유전자원등\"이라 한다)에 대한 정보를 수집하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«이용» : LegalTerm .geneticResources :=
  ⟨"이용", "제2조제4호", "\"이용\"이란 유전자원등을 활용하여 유전자원의 유전적ㆍ생화학적 구성성분에 관하여 생명공학기술 적용 등의 방법으로 연구ㆍ개발을 수행하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«이익» : LegalTerm .geneticResources :=
  ⟨"이익", "제2조제5호", "\"이익\"이란 유전자원등의 이용으로부터 발생하는 사용료ㆍ수입 등 금전적 이익과 기술이전, 연구결과의 공유 등 비금전적 이익을 말한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«정보관리센터» : Institution .geneticResources :=
  ⟨"정보관리센터", "제17조제1항", .required, "기후에너지환경부장관은 유전자원등에 대한 접근ㆍ이용 및 이익 공유에 관한 업무를 전문적으로 수행하기 위하여 정보관리센터(이하 \"유전자원정보관리센터\"라 한다)를 설치ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가의 유전자원등 보호ㆍ관리 정책. -/
abbrev policy (policyAdopted implemented : Prop) : Prop :=
  policyAdopted ∧ implemented

/-- 제24조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제23조제2항에 따라 위탁받은 업무에 종사하는 관계 전문기관ㆍ법인 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제2항. 국내 유전자원등에 대한 접근 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조. 국내 유전자원등에 대한 접근 신고의 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 국내 유전자원등에 대한 접근 및 이용의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 절차 준수의 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조. 규제의 재검토 중 ‘2년마다’. -/
abbrev cycle25 (years : Nat) : Prop :=
  years = 2

/-- 제26조. 벌칙 중 ‘3년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.GeneticResources
