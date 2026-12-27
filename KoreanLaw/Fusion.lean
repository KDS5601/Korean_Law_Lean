import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 핵융합에너지 개발진흥법 -/

namespace KoreanLaw.Fusion

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«핵융합» : LegalTerm .fusion :=
  ⟨"핵융합", "제2조제1호", "“핵융합”이라 함은 2개의 가벼운 원자핵이 융합반응을 일으켜 반응 전보다 무거운 원자핵이 생성되는 현상을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«핵융합에너지» : LegalTerm .fusion :=
  ⟨"핵융합에너지", "제2조제2호", "“핵융합에너지”라 함은 핵융합 과정에서 방출되는 모든 종류의 에너지를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«국가핵융합위원회» : Institution .fusion :=
  ⟨"국가핵융합위원회", "제6조제1항", .required, "핵융합에너지 연구개발에 관한 중요사항을 심의하기 위하여 과학기술정보통신부장관 소속하에 국가핵융합위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제6조제5항. 설치 선언. -/
def «설치».«실무위원회» : Institution .fusion :=
  ⟨"실무위원회", "제6조제5항", .required, "위원회에 상정할 안건에 관한 전문적인 검토와 사전조정을 위하여 위원회에 과학기술정보통신부 제1차관을 위원장으로 하는 실무위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 국가핵융합위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 15

/-- 제15조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
위원회 및 실무위원회의 위원 중 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 핵융합에너지개발진흥기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p2 (years : Nat) : Prop :=
  years = 5

/-- 제5조제1항. 시행계획의 수립과 추진 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 국가핵융합위원회 중 ‘15인 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제8조제1항. 핵융합에너지 연구개발사업의 추진 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조. 벌칙 중 ‘3년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.Fusion
