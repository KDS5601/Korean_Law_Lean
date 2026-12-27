import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지능형 로봇 개발 및 보급 촉진법 -/

namespace KoreanLaw.Robots

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지능형 로봇» : LegalTerm .robots :=
  ⟨"지능형 로봇", "제2조제1호", "“지능형 로봇”이란 외부환경을 스스로 인식하고 상황을 판단하여 자율적으로 동작하는 기계장치(기계장치의 작동에 필요한 소프트웨어를 포함한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지능형 로봇윤리헌장» : LegalTerm .robots :=
  ⟨"지능형 로봇윤리헌장", "제2조제2호", "“지능형 로봇윤리헌장”이란 지능형 로봇의 기능과 지능이 발전함에 따라 발생할 수 있는 사회질서의 파괴 등 각종 폐해를 방지하여 지능형 로봇이 인간의 삶의 질 향상에 이바지 할 수 있도록 지능형 로봇의 개발ㆍ제조 및 사용에 관계하는 자에 대한 행동지침을 정한 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«로봇랜드» : LegalTerm .robots :=
  ⟨"로봇랜드", "제2조제4호", "“로봇랜드”란 제30조에 따라 지정된 조성지역으로서 지능형 로봇의 개발 및 보급을 위하여 각종 지능형 로봇이 활용되는 시설과 그 밖의 부대시설이 설치된 지역을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«실외이동로봇» : LegalTerm .robots :=
  ⟨"실외이동로봇", "제2조제4호의2", "“실외이동로봇”이란 배송 등을 위하여 자율주행(원격제어를 포함한다)으로 운행할 수 있는 지능형 로봇을 말한다."⟩

/-- 제5조의2제1항. 설치 선언. -/
def «설치».«로봇산업정책심의회» : Institution .robots :=
  ⟨"로봇산업정책심의회", "제5조의2제1항", .required, "지능형 로봇의 개발 및 보급 정책에 관한 다음 각 호의 사항을 심의하기 위하여 산업통상부에 로봇산업정책심의회(이하 이 조에서 “정책심의회”라 한다)를 둔다.\n1. 지능형 로봇의 개발 및 보급 정책 추진을 위한 기본계획 및 실행계획의 수립ㆍ추진에 관한 사항\n2. 관계 중앙행정기관의 기본계획 및 실행계획 추진실적의 점검에 관한 사항\n3. 지능형 로봇의 개발 및 보급 관련 재정의 확보 방안에 관한 사항\n4. 지능형 로봇윤리헌장에 관한 사항\n5. 관계 중앙행정기관의 장에 대한 지능형 로봇의 개발 및 보급 관련 법령ㆍ제도 개선 권고에 관한 사항\n6. 지능형 로봇의 개발 및 보급과 관련하여 관계 중앙행정기관의 장이 요청하는 사항\n7. 그 밖에 정책심의회의 위원장이 회의에 부치는 사항"⟩

/-- 제5조의2제3항. 설치 선언. -/
def «설치».«로봇윤리자문위원회» : Institution .robots :=
  ⟨"로봇윤리자문위원회", "제5조의2제3항", .required, "정책심의회에 지능형 로봇윤리헌장 등에 관한 조사ㆍ연구 및 의견수렴을 위하여 관계 중앙행정기관의 공무원과 관련 분야의 전문지식과 경험이 풍부한 사람을 구성원으로 하는 로봇윤리자문위원회를 둔다."⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«한국로봇산업진흥원» : Institution .robots :=
  ⟨"한국로봇산업진흥원", "제41조제1항", .required, "지능형 로봇산업 진흥을 위한 사업을 효율적이고 체계적으로 추진하고 지능형 로봇산업 관련 정책의 개발을 지원하기 위하여 한국로봇산업진흥원(이하 “진흥원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제37조제4항. 준공확인증명서 교부 전 조성 토지·시설의 사용 금지와 신고·허가 예외. -/
abbrev earlyUse (certificate reported permitted used : Prop) : Prop :=
  ¬certificate ∧ ¬reported ∧ ¬permitted → ¬used

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제3항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조의2제2항. 로봇산업정책심의회 중 ‘25명 이내’. -/
abbrev bound5s2p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제7조제2항. 산업통계 및 실태조사 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 산업통계 및 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조의2제1항. 지능형 로봇 손해보장사업의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 조성실행계획의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 로봇랜드 조성지역 등의 실효 중 ‘2년 이내’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제2항. 로봇랜드 조성지역 등의 실효 중 ‘2년 이내’. -/
abbrev bound32p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제3항. 로봇랜드 조성지역 등의 실효 중 ‘2년 이내’. -/
abbrev bound32p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제4항. 로봇랜드 조성지역 등의 실효 중 ‘1년 이내’. -/
abbrev bound32p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조제1항. 조성실행계획의 승인취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제2항. 인ㆍ허가 등의 의제 중 ‘30일 이내’. -/
abbrev bound36p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조의3제1항. 안전인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조의3제1항. 안전인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound40s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조의2제1항. 지능형로봇전문기업의 지정 중 각 호의 결합(모두). -/
abbrev allItems42s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제42조의3제1항. 지능형로봇전문기업 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle46s2 (years : Nat) : Prop :=
  years = 3

/-- 제47조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제47조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제47조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p3 (item3 item4 : Prop) : Prop :=
  item3 ∨ item4

/-- 제47조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound47p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제49조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Robots
