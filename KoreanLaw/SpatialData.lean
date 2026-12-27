import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가공간정보 기본법 -/

namespace KoreanLaw.SpatialData

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공간정보» : LegalTerm .spatialData :=
  ⟨"공간정보", "제2조제1호", "\"공간정보\"란 지상ㆍ지하ㆍ수상ㆍ수중 등 공간상에 존재하는 자연적 또는 인공적인 객체에 대한 위치정보 및 이와 관련된 공간적 인지 및 의사결정에 필요한 정보를 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«기본공간정보» : LegalTerm .spatialData :=
  ⟨"기본공간정보", "제2조제1호의2", "\"기본공간정보\"란 공간정보체계를 효율적으로 구축ㆍ활용하고 다른 공간정보를 생산ㆍ융복합ㆍ활용하는 데 기준이 되는 기본적인 공간정보로 제19조제1항에 따라 국토교통부장관이 관보에 고시하는 정보를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공간정보데이터베이스» : LegalTerm .spatialData :=
  ⟨"공간정보데이터베이스", "제2조제2호", "\"공간정보데이터베이스\"란 공간정보를 체계적으로 정리하여 사용자가 검색하고 활용할 수 있도록 가공한 정보의 집합체를 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«기본공간정보데이터베이스» : LegalTerm .spatialData :=
  ⟨"기본공간정보데이터베이스", "제2조제2호의2", "\"기본공간정보데이터베이스\"란 제19조제2항에 따라 기본공간정보를 구축ㆍ관리하는 기관의 장이 기본공간정보를 정리하여 구축한 공간정보데이터베이스를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공간정보체계» : LegalTerm .spatialData :=
  ⟨"공간정보체계", "제2조제3호", "\"공간정보체계\"란 공간정보를 효과적으로 수집ㆍ저장ㆍ가공ㆍ분석ㆍ활용ㆍ표현할 수 있도록 서로 유기적으로 연계된 컴퓨터의 하드웨어, 소프트웨어, 데이터베이스 및 인적자원의 결합체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«관리기관» : LegalTerm .spatialData :=
  ⟨"관리기관", "제2조제4호", "\"관리기관\"이란 공간정보를 생산하거나 관리하는 중앙행정기관, 지방자치단체, 그 밖에 대통령령으로 정하는 기관(민간기관을 포함한다)을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«국가공간정보체계» : LegalTerm .spatialData :=
  ⟨"국가공간정보체계", "제2조제5호", "\"국가공간정보체계\"란 관리기관이 구축및관리하는 공간정보체계를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«국가공간정보통합체계» : LegalTerm .spatialData :=
  ⟨"국가공간정보통합체계", "제2조제6호", "\"국가공간정보통합체계\"란 기본공간정보데이터베이스를 기반으로 국가공간정보체계를 통합 또는 연계하여 국토교통부장관이 구축ㆍ운용하는 공간정보체계를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공간객체등록번호» : LegalTerm .spatialData :=
  ⟨"공간객체등록번호", "제2조제7호", "\"공간객체등록번호\"란 공간정보를 효율적으로 관리 및 활용하기 위하여 자연적 또는 인공적 객체에 부여하는 공간정보의 유일식별번호를 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«국가공간정보위원회» : Institution .spatialData :=
  ⟨"국가공간정보위원회", "제5조제1항", .required, "국가공간정보정책에 관한 사항을 심의ㆍ조정하기 위하여 국토교통부에 국가공간정보위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제5조제6항. 설치 선언. -/
def «설치».«전문위원회» : Institution .spatialData :=
  ⟨"전문위원회", "제5조제6항", .optional, "위원회는 제2항에 따른 심의 사항을 전문적으로 검토하기 위하여 전문위원회를 둘 수 있다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«국가공간정보센터» : Institution .spatialData :=
  ⟨"국가공간정보센터", "제25조제1항", .required, "국토교통부장관은 다음 각 호의 업무를 수행하기 위하여 국가공간정보센터를 설치하고 운영하여야 한다.\n1. 공간정보의 수집ㆍ저장ㆍ가공ㆍ분석ㆍ활용 및 정보이용자에 대한 제공\n2. 제1호의 업무를 위한 플랫폼의 구축ㆍ운영 및 지원\n3. 국가공간정보통합체계의 구축 및 운영\n4. 제24조제4항에 따른 공간정보의 오류의 수정 또는 보완의 요구 및 같은 조 제5항에 따른 지원\n5. 그 밖에 대통령령으로 정하는 국가공간정보센터의 운영ㆍ관리에 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조의2. 공간정보 취득ㆍ관리의 기본원칙 중 각 호의 결합(어느 하나). -/
abbrev items3s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조. 다른 법률과의 관계. -/
abbrev applicability (spatialDataMatter specialRule thisActApplies : Prop) : Prop :=
  spatialDataMatter ∧ ¬ specialRule → thisActApplies

/-- 제5조제1항. 국가공간정보위원회. -/
abbrev committee (establishedAtTransportMinistry deliberates coordinates : Prop) : Prop :=
  establishedAtTransportMinistry ∧ deliberates ∧ coordinates

/-- 제5조제3항. 국가공간정보위원회 중 수치 기준 ‘30인 이내’. -/
abbrev bound5p3 (people : Nat) : Prop := people ≤ 30

/-- 제6조제1항. 국가공간정보정책 기본계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound6p1 (years : Nat) : Prop := years = 5

/-- 제6조제2항. 국가공간정보정책 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제1항. 국가공간정보정책 시행계획 중 주기 ‘매년’. -/
def intervalYears7p1 : Nat := 1

/-- 제7조제2항. 국가공간정보정책 시행계획 중 주기 ‘매년’. -/
def intervalYears7p2 : Nat := 1

/-- 제8조제2항. 관리기관과의 협의 등 중 수치 기준 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop := days ≤ 30

/-- 제10조. 정부의 지원 중 각 호의 결합(어느 하나). -/
abbrev items10 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조제1항. 국가공간정보정책에 관한 연차보고 중 주기 ‘매년’. -/
def intervalYears11p1 : Nat := 1

/-- 제11조제2항. 국가공간정보정책에 관한 연차보고 중 각 호의 결합(모두). -/
abbrev items11p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제34조제2항. 공간정보의 복제 및 판매 등 중 각 호의 결합(어느 하나). -/
abbrev items34p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조의2제2항. 보안심사 중 수치 기준 ‘1년 이내’. -/
abbrev bound35s2p2 (years : Nat) : Prop := years ≤ 1

/-- 제35조의4제1항. 보안심사 전문기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev items35s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조의4제1항. 보안심사 전문기관의 지정취소 등 중 수치 기준 ‘6개월 이내’. -/
abbrev bound35s4p1 (months : Nat) : Prop := months ≤ 6

/-- 제38조의3. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev items38s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound39_1 (years : Nat) : Prop := years ≤ 2

/-- 제39조. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound39_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items40 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound40_1 (years : Nat) : Prop := years ≤ 1

/-- 제40조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound40_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

end KoreanLaw.SpatialData
