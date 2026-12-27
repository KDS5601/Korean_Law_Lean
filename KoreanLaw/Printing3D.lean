import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 삼차원프린팅산업 진흥법 -/

namespace KoreanLaw.Printing3D

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«삼차원프린팅» : LegalTerm .printing3D :=
  ⟨"삼차원프린팅", "제2조제1호", "\"삼차원프린팅\"이란 삼차원형상을 구현하기 위한 전자적 정보(이하 \"삼차원 도면\"이라 한다)를 자동화된 출력장치를 통하여 입체화하는 활동을 의미한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«삼차원프린팅산업» : LegalTerm .printing3D :=
  ⟨"삼차원프린팅산업", "제2조제2호", "\"삼차원프린팅산업\"이란 삼차원프린팅과 관련된 장비ㆍ소재ㆍ소프트웨어ㆍ콘텐츠 등을 개발ㆍ제작ㆍ생산 또는 유통하거나 이에 관련된 서비스를 제공하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«삼차원프린팅사업» : LegalTerm .printing3D :=
  ⟨"삼차원프린팅사업", "제2조제3호", "\"삼차원프린팅사업\"이란 삼차원프린팅산업과 관련된 경제활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«삼차원프린팅서비스사업» : LegalTerm .printing3D :=
  ⟨"삼차원프린팅서비스사업", "제2조제4호", "\"삼차원프린팅서비스사업\"이란 삼차원프린팅사업 중 이용자와 공급계약을 체결하고 이용자를 위한 삼차원프린팅을 업으로 하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .printing3D :=
  ⟨"이용자", "제2조제5호", "\"이용자\"란 삼차원프린팅 장비ㆍ소재ㆍ소프트웨어ㆍ콘텐츠를 사용하거나 이를 이용한 서비스를 제공받는 자를 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«삼차원프린팅 종합지원센터» : Institution .printing3D :=
  ⟨"삼차원프린팅 종합지원센터", "제13조제1항", .optional, "정부는 삼차원프린팅 관련 창업 활동 등을 효율적으로 지원하기 위하여 삼차원프린팅 종합지원센터(이하 \"종합지원센터\"라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 삼차원프린팅산업 기본계획 주기와 정보통신 전략위원회의 심의 절차. -/
abbrev plan (years : Nat) (prepared reviewed confirmedAfterReview : Prop) : Prop :=
  years = 3 ∧ prepared ∧ reviewed ∧ confirmedAfterReview

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제5조제1항. 기본계획의 수립 및 시행 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 기본계획의 수립 및 시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제10조제4항. 기술 및 서비스 품질인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제5항. 기술 및 서비스 품질인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제5항제2호. 기술 및 서비스 품질인증 중 ‘3개월 이상’. -/
abbrev bound10p5i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제15조제2항. 삼차원프린팅서비스사업의 신고 중 ‘5인 이하’. -/
abbrev bound15p2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제15조제2항. 삼차원프린팅서비스사업의 신고 중 ‘1억원 이하’(원 단위). -/
abbrev amount15p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제17조. 제조물에 대한 책임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제1항. 영업정지 등 중 ‘6개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.Printing3D
