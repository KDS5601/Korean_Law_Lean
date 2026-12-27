import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 암관리법 -/

namespace KoreanLaw.Cancer

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조. 설치 선언. -/
def «설치».«국가암관리위원회» : Institution .cancer :=
  ⟨"국가암관리위원회", "제6조", .required, "종합계획의 수립 등 암관리에 관한 중요사항을 심의하기 위하여 보건복지부장관 소속으로 국가암관리위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제7조제3항. 설치 선언. -/
def «설치».«전문위원회» : Institution .cancer :=
  ⟨"전문위원회", "제7조제3항", .optional, "위원회는 업무를 효율적으로 수행하기 위하여 위원회의 위원과 외부 전문가로 구성되는 분야별 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 암 예방의 날 및 홍보 등 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 암관리종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 암관리종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조제1항. 위원회의 구성 중 ‘15인 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제7조제2항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제2항. 암데이터사업 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조의2제3항. 암생존자통합지지사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제3항. 역학조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation16p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제3항. 중앙암등록본부 및 지역암등록본부의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 중앙암등록본부 및 지역암등록본부의 지도ㆍ감독 등 중 ‘매년’의 주기. -/
abbrev annual18p1 (years : Nat) : Prop :=
  years = 1

/-- 제18조제2항. 중앙암등록본부 및 지역암등록본부의 지도ㆍ감독 등 중 ‘매년’의 주기. -/
abbrev annual18p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조의2제2항. 국가암데이터센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제5항. 지역암센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 임원 중 ‘9명 이내’. -/
abbrev bound31p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제31조제2항. 임원 중 ‘5명 이내’. -/
abbrev bound31p2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제46조. 비용 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제50조의2제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound50s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조의2제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제51조. 벌칙 중 ‘3년 이하’. -/
abbrev bound51 (years : Nat) : Prop :=
  years ≤ 3

/-- 제51조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount51 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제51조의2. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount51s2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제52조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Cancer
