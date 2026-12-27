import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 형사사법절차 전자화 촉진법 -/

namespace KoreanLaw.CriminalJusticeIT

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«형사사법업무» : LegalTerm .criminalJusticeIT :=
  ⟨"형사사법업무", "제2조제1호", "\"형사사법업무\"란 수사, 공소, 공판, 재판의 집행 등 형사사건의 처리와 관련된 업무를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«형사사법업무 처리기관» : LegalTerm .criminalJusticeIT :=
  ⟨"형사사법업무 처리기관", "제2조제2호", "\"형사사법업무 처리기관\"이란 법원, 법무부, 공소청(광역공소청, 지방공소청 및 지방공소청 지청을 포함한다. 이하 같다), 중대범죄수사청, 경찰청, 해양경찰청, 고위공직자범죄수사처, 국방부 및 그 소속 기관과 그 밖에 형사사법업무를 처리하는 기관으로서 대통령령으로 정하는 기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«형사사법정보» : LegalTerm .criminalJusticeIT :=
  ⟨"형사사법정보", "제2조제3호", "\"형사사법정보\"란 형사사법업무 처리기관이 형사사법업무 처리와 관련하여 형사사법정보시스템을 이용하여 작성하거나 취득하여 관리하고 있는 자료로서 전자적 방식으로 처리되어 부호, 문자, 음성, 음향 또는 영상 등으로 표현된 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«형사사법정보시스템» : LegalTerm .criminalJusticeIT :=
  ⟨"형사사법정보시스템", "제2조제4호", "\"형사사법정보시스템\"이란 형사사법업무 처리기관이 형사사법정보를 작성, 취득, 저장, 송신ㆍ수신하는 데 이용할 수 있도록 하드웨어, 소프트웨어, 데이터베이스, 네트워크, 보안요소 등을 결합시켜 구축한 전자적 관리체계를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«형사사법정보공통시스템» : LegalTerm .criminalJusticeIT :=
  ⟨"형사사법정보공통시스템", "제2조제5호", "\"형사사법정보공통시스템\"이란 형사사법정보시스템(이하 \"시스템\"이라 한다) 중 둘 이상의 형사사법업무 처리기관이 공동으로 사용하는 시스템을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«형사사법포털» : LegalTerm .criminalJusticeIT :=
  ⟨"형사사법포털", "제2조제6호", "\"형사사법포털\"이란 국민이 형사사법정보에 쉽고 신속하게 접근할 수 있도록 형사사법정보공통시스템(이하 \"공통시스템\"이라 한다)에 구축된 형사사법 관련 서비스 포털을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«실무협의회» : Institution .criminalJusticeIT :=
  ⟨"실무협의회", "제13조제1항", .required, "협의회의 업무를 효율적으로 지원하기 위하여 협의회에 형사사법정보체계 실무협의회(이하 \"실무협의회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제1항. 형사사법정보의 안전성 확보에 필요한 위험별 조치. -/
abbrev safeguards (loss theft leakage alteration damage : Prop) : Prop :=
  loss ∧ theft ∧ leakage ∧ alteration ∧ damage

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 형사사법절차 전자화 계획 중 각 호의 결합(모두). -/
abbrev allItems4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제15조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제15조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount15p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제15조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound15p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15p3 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.CriminalJusticeIT
