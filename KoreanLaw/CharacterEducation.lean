import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인성교육진흥법 -/

namespace KoreanLaw.CharacterEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인성교육» : LegalTerm .characterEducation :=
  ⟨"인성교육", "제2조제1호", "“인성교육”이란 자신의 내면을 바르고 건전하게 가꾸고 타인ㆍ공동체ㆍ자연과 더불어 살아가는 데 필요한 인간다운 성품과 역량을 기르는 것을 목적으로 하는 교육을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«핵심 가치ㆍ덕목» : LegalTerm .characterEducation :=
  ⟨"핵심 가치ㆍ덕목", "제2조제2호", "“핵심 가치ㆍ덕목”이란 인성교육의 목표가 되는 것으로 예(禮), 효(孝), 정직, 책임, 존중, 배려, 소통, 협동 등의 마음가짐이나 사람됨과 관련되는 핵심적인 가치 또는 덕목을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«핵심 역량» : LegalTerm .characterEducation :=
  ⟨"핵심 역량", "제2조제3호", "“핵심 역량”이란 핵심 가치ㆍ덕목을 적극적이고 능동적으로 실천 또는 실행하는 데 필요한 지식과 공감ㆍ소통하는 의사소통능력이나 갈등해결능력 등이 통합된 능력을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«학교» : LegalTerm .characterEducation :=
  ⟨"학교", "제2조제4호", "“학교”란 다음 각 목의 어느 하나에 해당하는 기관을 말한다.\n가. 「유아교육법」 제2조제2호에 따른 유치원\n나. 「초ㆍ중등교육법」 제2조에 따른 학교\n다. 「재외국민의 교육지원 등에 관한 법률」 제2조제3호에 따른 한국학교"⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«인성교육진흥위원회» : Institution .characterEducation :=
  ⟨"인성교육진흥위원회", "제9조제1항", .required, "인성교육에 관한 다음 각 호의 사항을 심의하기 위하여 교육부장관 소속으로 인성교육진흥위원회(이하 “위원회”라 한다)를 둔다.\n1. 인성교육정책의 목표와 추진방향에 관한 사항\n2. 종합계획 수립에 관한 사항\n3. 인성교육 추진실적 점검 및 평가에 관한 사항\n4. 인성교육 지원의 협력 및 조정에 관한 사항\n5. 그 밖에 인성교육 지원을 위하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제1항. 인성교육 인증일부터 최초 유효기간. -/
abbrev initialPeriod (years : Nat) : Prop :=
  years = 3

/-- 제13조제2항. 최대 한 번인 인증 연장의 기간 상한. -/
abbrev extension (count months : Nat) : Prop :=
  (count = 0 ∧ months = 0) ∨ (count = 1 ∧ 0 < months ∧ months ≤ 24)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 인성교육종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 인성교육종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제5항. 인성교육종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p5 (years : Nat) : Prop :=
  years = 5

/-- 제6조제6항. 인성교육종합계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 계획수립 등의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제2항. 인성교육진흥위원회 중 ‘20명 이내’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제9조제4항. 인성교육진흥위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 학교의 인성교육 기준과 운영 중 ‘매년’의 주기. -/
abbrev annual10p2 (years : Nat) : Prop :=
  years = 1

/-- 제13조제2항. 인증의 유효기간 중 ‘2년 이내’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 인성교육의 추진성과 및 활동 평가 중 ‘1년마다’. -/
abbrev cycle16p1 (years : Nat) : Prop :=
  years = 1

/-- 제22조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.CharacterEducation
