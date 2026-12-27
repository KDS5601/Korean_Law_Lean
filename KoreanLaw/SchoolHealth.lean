import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학교보건법 -/

namespace KoreanLaw.SchoolHealth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«건강검사» : LegalTerm .schoolHealth :=
  ⟨"건강검사", "제2조제1호", "“건강검사”란 신체의 발달상황 및 능력, 정신건강 상태, 생활습관, 질병의 유무 등에 대하여 조사하거나 검사하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학교» : LegalTerm .schoolHealth :=
  ⟨"학교", "제2조제2호", "“학교”란 「유아교육법」 제2조제2호, 「초ㆍ중등교육법」 제2조 및 「고등교육법」 제2조에 따른 각 학교를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관할청» : LegalTerm .schoolHealth :=
  ⟨"관할청", "제2조제3호", "“관할청”이란 다음 각 목의 구분에 따른 지도ㆍ감독기관을 말한다.\n가. 「유아교육법」 제7조제1호에 따른 국립유치원 및 「초ㆍ중등교육법」 제3조제1호에 따른 국립학교: 교육부장관\n나. 「유아교육법」 제7조제2호ㆍ제3호에 따른 공립유치원ㆍ사립유치원 및 「초ㆍ중등교육법」 제3조제2호ㆍ제3호에 따른 공립학교ㆍ사립학교: 교육감\n다. 「고등교육법」 제2조에 따른 학교: 교육부장관"⟩

/-- 제16조의2제2항. 설치 선언. -/
def «설치».«학생건강증진센터» : Institution .schoolHealth :=
  ⟨"학생건강증진센터", "제16조의2제2항", .optional, "교육감은 다음 각 호의 업무를 수행하기 위하여 관할 지역에 학생건강증진센터를 설치ㆍ운영할 수 있다.\n1. 학생의 신체발달 상황 및 생활습관, 정신건강 상태 등의 실태조사\n2. 학생의 건강증진 개선을 위한 프로그램의 개발ㆍ운영\n3. 학생의 신체 및 정신건강 증진을 위한 상담\n4. 건강이 취약한 학생에 대한 지원\n5. 그 밖에 학생의 건강증진을 위하여 교육감이 필요하다고 정하는 사항"⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«시ㆍ도학교보건위원회» : Institution .schoolHealth :=
  ⟨"시ㆍ도학교보건위원회", "제17조제1항", .required, "제2조의2에 따른 기본계획 및 학교보건의 중요시책을 심의하기 위하여 교육감 소속으로 시ㆍ도학교보건위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제2항. 제2ㆍ3항의 학교 규모에 따른 보건교사 배치. 고등교육법상 학교는 이 조의 적용에서 제외. -/
abbrev schoolNurses (higherEducation smallSchool largeSchool itinerant : Prop) (teachers : Nat) :
    Prop :=
  ¬higherEducation → (1 ≤ teachers ∨ (smallSchool ∧ itinerant)) ∧ (largeSchool → 2 ≤ teachers)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의3제1항. 학생건강증진 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle2s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제2조의3제2항. 학생건강증진 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems2s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제2조의3제3항. 학생건강증진 기본계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation2s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제4조제2항. 학교의 환경위생 및 식품위생 중 ‘2회 이상’. -/
abbrev bound4p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제4조의2제1항. 공기 질의 유지ㆍ관리 특례 중 ‘1회 이상’. -/
abbrev bound4s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제4조의2제2항. 공기 질의 유지ㆍ관리 특례 중 ‘2회 이상’. -/
abbrev bound4s2p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제4조의2제2항. 공기 질의 유지ㆍ관리 특례 중 ‘매년’의 주기. -/
abbrev annual4s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 건강검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의2제1항. 학생건강증진 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual7s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 등교 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제2항. 보건교육 등 중 ‘매년’의 주기. -/
abbrev annual9s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조의3제1항. 마약류 중독ㆍ오남용 예방교육 중 ‘매년’의 주기. -/
abbrev annual9s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제1항. 예방접종 완료 여부의 검사 중 ‘90일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제14조제2항. 질병의 예방 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제3항. 학교에 두는 의료인ㆍ약사 및 보건교사 중 ‘2명 이상’. -/
abbrev bound15p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제17조제2항. 학교보건위원회 중 ‘15명 이내’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제19조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.SchoolHealth
