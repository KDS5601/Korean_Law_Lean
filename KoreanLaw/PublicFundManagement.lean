import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공자금관리기금법 -/

namespace KoreanLaw.PublicFundManagement

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조의2제1호. 정의 선언. -/
def «정의».«융자» : LegalTerm .publicFundManagement :=
  ⟨"융자", "제1조의2제1호", "“융자”란 정부가 국민의 복지 향상과 주요 산업 지원을 위하여 자금을 빌려 주는 것을 말한다."⟩

/-- 제1조의2제2호. 정의 선언. -/
def «정의».«재정차관자금» : LegalTerm .publicFundManagement :=
  ⟨"재정차관자금", "제1조의2제2호", "“재정차관자금”이란 정부가 차용인이 되어 국제경제협력기구, 외국정부 또는 외국법인과 체결한 공공차관협약(이하 “공공차관협약”이라 한다)에 따라 도입하는 자금과 그 운용에서 생기는 자금을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«공공자금관리기금운용위원회» : Institution .publicFundManagement :=
  ⟨"공공자금관리기금운용위원회", "제10조제1항", .required, "관리기금의 운용 및 관리에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 공공자금관리기금운용위원회(이하 “위원회”라 한다)를 둔다.\n1. 관리기금의 운용 및 관리에 관한 주요 정책\n2. 관리기금 운용계획의 수립 및 변경(제3조제2항제1호ㆍ제4호 및 제4조제2항제1호의 사항에 관한 지출금액의 변경만 해당한다)\n3. 관리기금 결산보고서\n4. 예수금이나 예탁금의 이자율과 기간의 결정 또는 변경\n5. 융자금의 이자율과 기간의 결정 또는 변경\n6. 그 밖에 위원회의 위원장이 필요하다고 인정하여 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제2항. 공공자금관리기금운용위원회의 설치. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 관리기금에의 예탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제1항. 예수기간 및 이자율 등 중 ‘1개월 이상’. -/
abbrev bound7p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제9조제5항. 관리기금 운용계획 중 ‘매년’의 주기. -/
abbrev annual9p5 (years : Nat) : Prop :=
  years = 1

/-- 제9조제6항. 관리기금 운용계획 중 ‘매년’의 주기. -/
abbrev annual9p6 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 공공자금관리기금운용위원회의 설치 중 ‘15명 이내’. -/
abbrev bound10p2 (people : Nat) : Prop :=
  people ≤ 15

end KoreanLaw.PublicFundManagement
