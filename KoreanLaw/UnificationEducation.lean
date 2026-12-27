import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 통일교육 지원법 -/

namespace KoreanLaw.UnificationEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«통일교육» : LegalTerm .unificationEducation :=
  ⟨"통일교육", "제2조제1호", "\"통일교육\"이란 자유민주주의에 대한 신념과 민족공동체의식 및 건전한 안보관을 바탕으로 평화적 통일을 이룩하는 데 필요한 가치관과 태도를 기르도록 하기 위한 교육을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역통일교육센터» : LegalTerm .unificationEducation :=
  ⟨"지역통일교육센터", "제2조제2호", "\"지역통일교육센터\"란 지역주민을 대상으로 통일교육을 하고, 통일교육에 관한 정보를 수집ㆍ제공하는 기능 등을 수행하기 위하여 제6조의3에 따라 통일부장관이 지정하는 기관ㆍ단체 또는 시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«통일관» : LegalTerm .unificationEducation :=
  ⟨"통일관", "제2조제3호", "\"통일관\"이란 북한 및 통일에 관한 자료 전시나 체험 등을 통하여 북한에 대한 이해의 폭을 넓히고 국민의 통일의식을 함양하기 위하여 제6조의4에 따라 통일부장관이 지정하거나 설치하는 시설을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«통일교육협의회» : Institution .unificationEducation :=
  ⟨"통일교육협의회", "제10조제1항", .optional, "통일교육을 하는 자는 효율적인 통일교육을 위한 협의ㆍ조정, 그 밖에 상호 간의 협력증진을 위하여 통일부장관의 인가를 받아 통일교육협의회(이하 \"협의회\"라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 통일부장관의 기본계획 수립·변경 전 관계 중앙행정기관장 협의와 경미한 변경 예외. -/
abbrev consultation (adopting revising minorChange consultedInAdvance : Prop) : Prop :=
  adopting ∨ (revising ∧ ¬minorChange) → consultedInAdvance

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의3. 통일교육주간 중 ‘매년’의 주기. -/
abbrev annual3s3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 통일교육기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 통일교육기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제6조제6항. 통일교육기본계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p6 (years : Nat) : Prop :=
  years = 1

/-- 제6조의3제3항. 지역통일교육센터의 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조의3제4항. 지역통일교육센터의 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의3제4항. 지역통일교육센터의 지정ㆍ운영 중 ‘6개월 이내’. -/
abbrev bound6s3p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제6조의5. 통일관에 관한 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의6제1항. 통일관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제4항. 학교의 통일교육 진흥 중 ‘매년’의 주기. -/
abbrev annual8p4 (years : Nat) : Prop :=
  years = 1

/-- 제10조의2제2항. 통일교육위원 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의2제6항. 통일교육위원 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제2항. 관계 기관의 협조 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.UnificationEducation
