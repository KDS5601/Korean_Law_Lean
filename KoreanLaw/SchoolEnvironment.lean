import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교육환경 보호에 관한 법률 -/

namespace KoreanLaw.SchoolEnvironment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«교육환경» : LegalTerm .schoolEnvironment :=
  ⟨"교육환경", "제2조제1호", "\"교육환경\"이란 학생의 보건ㆍ위생, 안전, 학습 등에 지장이 없도록 하기 위한 학교 및 학교 주변의 모든 요소를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학교» : LegalTerm .schoolEnvironment :=
  ⟨"학교", "제2조제2호", "\"학교\"란 「유아교육법」 제2조제2호에 따른 유치원, 「초ㆍ중등교육법」 제2조 및 「고등교육법」 제2조에 따른 학교, 그 밖에 다른 법률에 따라 설치된 각급학교(국방ㆍ치안 등의 사유로 정보공시가 어렵다고 대통령령으로 정하는 학교는 제외한다)를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«학교설립예정지» : LegalTerm .schoolEnvironment :=
  ⟨"학교설립예정지", "제2조제3호", "\"학교설립예정지\"란 다음 각 목의 어느 하나에 해당하는 용지를 말한다.\n가. 「국토의 계획 및 이용에 관한 법률」 제30조에 따라 도시ㆍ군관리계획으로 결정되어 고시된 학교용지\n나. 「유아교육법」 제2조제2호에 따른 유치원을 설립하려는 자가 확보한 유치원 용지[사립유치원을 설립하는 경우에는 특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도 교육감(이하 \"교육감\"이라 한다)의 설립인가를 받은 용지를 말한다]\n다. 「초ㆍ중등교육법」 제2조제4호에 따른 특수학교를 설립하려는 자가 확보한 특수학교 용지(사립특수학교를 설립하는 경우에는 교육감의 설립인가를 받은 용지를 말한다)\n라. 「초ㆍ중등교육법」 제60조의3에 따른 대안학교를 설립하려는 자가 확보한 대안학교 용지(사립대안학교를 설립하는 경우에는 교육감의 설립인가를 받은 용지를 말한다)"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«학교경계» : LegalTerm .schoolEnvironment :=
  ⟨"학교경계", "제2조제4호", "\"학교경계\"란 「공간정보의 구축 및 관리 등에 관한 법률」 제2조제19호에 따른 지적공부(地籍公簿)에 등록된 학교용지 경계를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«학교설립예정지 경계» : LegalTerm .schoolEnvironment :=
  ⟨"학교설립예정지 경계", "제2조제5호", "\"학교설립예정지 경계\"란 제3호가목부터 라목까지에 따라 고시 또는 확보된 학교용지의 경계를 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«시ㆍ도교육환경보호위원회» : Institution .schoolEnvironment :=
  ⟨"시ㆍ도교육환경보호위원회", "제5조제1항", .required, "교육환경 보호를 위한 다음 각 호의 사항을 심의하기 위하여 교육감 소속으로 시ㆍ도교육환경보호위원회(이하 \"시ㆍ도위원회\"라 한다)를 둔다.\n1. 교육감의 교육환경 보호에 관한 시책\n2. 시행계획\n3. 제6조제1항에 따른 교육환경평가서\n4. 그 밖에 관할 구역의 교육환경 보호와 관련하여 위원장이 회의에 부치는 사항"⟩

/-- 제5조제8항. 설치 선언. -/
def «설치».«지역교육환경보호위원회» : Institution .schoolEnvironment :=
  ⟨"지역교육환경보호위원회", "제5조제8항", .qualified, "교육감은 제9조에 따른 교육환경보호구역 내 금지행위 및 시설이 교육환경에 미치는 영향에 대하여 심의하기 위하여 「지방교육자치에 관한 법률」 제34조에 따른 교육지원청에 지역교육환경보호위원회(이하 \"지역위원회\"라 한다)를 두어야 한다. 다만, 교육지원청이 없는 경우 시ㆍ도위원회의 심의를 받는다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 교육환경보호기본계획 등의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 교육환경보호기본계획 등의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제2항. 시ㆍ도교육환경보호위원회 등 중 ‘15명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제5조제3항제4호. 시ㆍ도교육환경보호위원회 등 중 ‘5년 이상’. -/
abbrev bound5p3i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제4항. 교육환경평가서의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제3항. 교육환경보호구역의 설정 등 중 ‘30일 이내’. -/
abbrev bound8p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제4항. 교육환경보호구역의 설정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의2제3항. 교육환경보호구역에서의 옥외집회 및 시위의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의2제4항. 교육환경보호구역에서의 옥외집회 및 시위의 제한 등 중 ‘2일 이내’. -/
abbrev bound9s2p4 (days : Nat) : Prop :=
  days ≤ 2

/-- 제10조제4항. 금지행위 등에 대한 조치 중 ‘1개월 이내’. -/
abbrev bound10p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제16조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제16조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount16p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제17조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.SchoolEnvironment
