import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방공기업법 -/

namespace KoreanLaw.LocalEnterprises

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제35조의2제1항. 설치 선언. -/
def «설치».«회계감사인선임위원회» : Institution .localEnterprises :=
  ⟨"회계감사인선임위원회", "제35조의2제1항", .required, "지방자치단체의 장은 회계감사인을 선임하기 위하여 회계감사인선임위원회를 구성ㆍ운영하여야 한다."⟩

/-- 제61조제2항. 정의 선언. -/
def «정의».«영리를 목적으로 하는 업무» : LegalTerm .localEnterprises :=
  ⟨"영리를 목적으로 하는 업무", "제61조제2항", "제1항에서 “영리를 목적으로 하는 업무”란 해당 업무에 종사함으로써 직무에 부당한 영향을 끼치거나 직무능률을 떨어뜨릴 우려가 있는 업무 등으로서 대통령령으로 정하는 업무를 말한다."⟩

/-- 제76조제1항. 설치 선언. -/
def «설치».«지방공단» : Institution .localEnterprises :=
  ⟨"지방공단", "제76조제1항", .optional, "지방자치단체는 제2조의 사업을 효율적으로 수행하기 위하여 필요한 경우에는 지방공단(이하 “공단”이라 한다)을 설립할 수 있다."⟩

/-- 제78조의4제1항. 설치 선언. -/
def «설치».«지방공기업평가원» : Institution .localEnterprises :=
  ⟨"지방공기업평가원", "제78조의4제1항", .required, "지방공기업에 대한 경영평가, 관련 정책의 연구, 임직원에 대한 교육 등을 전문적으로 지원하기 위하여 지방공기업평가원(이하 “평가원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제75조. 지방공사에 대한 상법상 주식회사 규정의 준용 범위. -/
abbrev stockCompanyRule (regulatedHere compatible : Prop) (article : Nat) : Prop :=
  ¬regulatedHere ∧ compatible ∧ article ≠ 292

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제2조제2항. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제1항. 지방직영기업의 중장기경영관리계획의 수립 중 ‘매년’의 주기. -/
abbrev annual9s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조의2제2항. 지방직영기업의 중장기경영관리계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems9s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제19조제1항. 지방채 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제3항. 지방채 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제3항. 예산의 편성 중 ‘매년’의 주기. -/
abbrev annual23p3 (years : Nat) : Prop :=
  years = 1

/-- 제35조제2항. 결산 중 ‘2개월 이내’. -/
abbrev bound35p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제37조제1항. 이익의 처리 중 ‘10분의 1 이상’. -/
abbrev ratio37p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제50조제3항. 공동설립 중 각 호의 결합(모두). -/
abbrev allItems50p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제54조제3항. 다른 법인에 대한 출자 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems56p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제56조제2항. 정관 중 각 호의 결합(모두). -/
abbrev allItems56p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제57조의2. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제1항. 임직원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제64조의2제4항. 회계처리의 원칙 등 중 ‘2년 이내’. -/
abbrev bound64s2p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조의3제1항. 중장기재무관리계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual64s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제64조의3제2항. 중장기재무관리계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems64s3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제64조의4제2항. 청렴서약서의 제출 중 각 호의 결합(모두). -/
abbrev allItems64s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제64조의5. 청렴서약 위반에 따른 계약의 해제ㆍ해지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조의6제1항. 이의신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem64s6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제64조의6제3항. 이의신청 중 ‘20일 이내’. -/
abbrev bound64s6p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제65조의3제2항. 신규 투자사업의 타당성 검토 중 각 호의 결합(어느 하나). -/
abbrev anyItem65s3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제66조제1항. 결산 중 ‘2개월 이내’. -/
abbrev bound66p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제77조의2제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제78조제3항. 경영평가 및 지도 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation78p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제78조제6항. 경영평가 및 지도 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제78조의2제1항. 경영진단 및 경영 개선 명령 중 ‘1개월 이내’. -/
abbrev bound78s2p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제78조의2제2항. 경영진단 및 경영 개선 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem78s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제78조의4제5항. 지방공기업평가원의 설립ㆍ운영 중 ‘12명 이내’. -/
abbrev bound78s4p5 (people : Nat) : Prop :=
  people ≤ 12

/-- 제78조의5제2항. 지방공기업정책위원회 중 ‘15명 이내’. -/
abbrev bound78s5p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제78조의6제1항. 주민 등의 의견청취 중 각 호의 결합(어느 하나). -/
abbrev anyItem78s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제78조의7. 국회에 대한 보고 중 ‘3개월 이내’. -/
abbrev bound78s7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제78조의7. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual78s7 (years : Nat) : Prop :=
  years = 1

/-- 제80조제4항. 공사와 공단의 조직변경 중 ‘20일 이내’. -/
abbrev bound80p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제80조의2. 수사기관 등의 수사 등 개시ㆍ종료 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem80s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제80조의2. 수사기관 등의 수사 등 개시ㆍ종료 통보 중 ‘10일 이내’. -/
abbrev bound80s2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제81조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound81p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제81조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount81p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제81조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound81p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제81조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount81p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제81조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound81p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제81조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount81p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제81조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조제4항. 벌칙 중 ‘2년 이하’. -/
abbrev bound81p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제81조제4항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount81p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제82조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound82p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제82조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount82p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제83조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount83 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제84조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount84p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제85조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem85 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.LocalEnterprises
