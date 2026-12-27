import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 독도의 지속가능한 이용에 관한 법률 -/

namespace KoreanLaw.Dokdo

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«지속가능한 이용» : LegalTerm .dokdo :=
  ⟨"지속가능한 이용", "제3조제1호", "“지속가능한 이용”이란 현재와 장래의 세대가 동등한 기회를 가지고 독도와 독도 주변 해역을 이용하거나 그 혜택을 누릴 수 있도록 하는 것을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«생태계» : LegalTerm .dokdo :=
  ⟨"생태계", "제3조제2호", "“생태계”란 독도와 독도 주변 해역의 생물공동체와 이를 둘러싼 무기적(無機的) 또는 유기적(有機的) 환경이 결합된 물질계 또는 기능계를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«독도 주변 해역의 해양수산자원» : LegalTerm .dokdo :=
  ⟨"독도 주변 해역의 해양수산자원", "제3조제3호", "“독도 주변 해역의 해양수산자원”이란 독도 주변 해역에서 개발ㆍ이용이 가능한 해양생물자원, 해양광물자원 등 국가경제 및 국민생활에 유용한 자원을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«독도의용수비대» : LegalTerm .dokdo :=
  ⟨"독도의용수비대", "제3조제4호", "“독도의용수비대”란 우리의 영토인 독도를 일본의 침탈로부터 수호하기 위하여 1953년 4월 20일 독도에 상륙하여 1956년 12월 30일 국립경찰에 수비 업무와 장비 모두를 인계할 때까지 활동한 33명의 의용수비대원이 결성한 단체를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«독도지속가능이용위원회» : Institution .dokdo :=
  ⟨"독도지속가능이용위원회", "제7조제1항", .required, "독도의 지속가능이용과 관련된 중요 사항을 심의하기 위하여 국무총리 소속으로 독도지속가능이용위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제7조제6항. 설치 선언. -/
def «설치».«독도지속가능이용실무위원회» : Institution .dokdo :=
  ⟨"독도지속가능이용실무위원회", "제7조제6항", .required, "위원회에 상정할 안건을 미리 검토하고 위원회가 위임한 안건을 심의하기 위하여 위원회에 독도지속가능이용실무위원회(이하 이 조에서 “실무위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 독도지속가능이용위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 독도의 지속가능한 이용을 위한 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 독도의 지속가능한 이용을 위한 기본계획의 수립 중 ‘30일 이내’. -/
abbrev bound4p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조. 기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제6조제2항. 기본계획의 시행 등 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조제3항. 기본계획의 시행 등 중 ‘2년마다’. -/
abbrev cycle6p3 (years : Nat) : Prop :=
  years = 2

/-- 제7조제2항. 독도지속가능이용위원회 중 ‘20명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제13조제1항. 연차보고 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.Dokdo
