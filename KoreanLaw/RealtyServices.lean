import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부동산서비스산업 진흥법 -/

namespace KoreanLaw.RealtyServices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«부동산서비스» : LegalTerm .realtyServices :=
  ⟨"부동산서비스", "제2조제1호", "\"부동산서비스\"란 부동산에 대한 기획, 개발, 임대, 관리, 중개, 평가, 자금조달, 자문, 정보제공 등의 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«부동산서비스산업» : LegalTerm .realtyServices :=
  ⟨"부동산서비스산업", "제2조제2호", "\"부동산서비스산업\"이란 부동산서비스를 통하여 경제적 또는 사회적 부가가치를 창출하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부동산서비스사업» : LegalTerm .realtyServices :=
  ⟨"부동산서비스사업", "제2조제3호", "\"부동산서비스사업\"이란 부동산서비스 활동을 수행하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«부동산서비스사업자» : LegalTerm .realtyServices :=
  ⟨"부동산서비스사업자", "제2조제4호", "\"부동산서비스사업자\"란 부동산서비스사업을 영위하는 자를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«부동산서비스산업정책위원회» : Institution .realtyServices :=
  ⟨"부동산서비스산업정책위원회", "제6조제1항", .required, "부동산서비스산업에 대한 중요한 정책의 심의ㆍ조정 등을 수행하기 위하여 국토교통부에 부동산서비스산업정책위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제6조제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .realtyServices :=
  ⟨"분과위원회", "제6조제4항", .optional, "위원회는 소관 사무를 전문적으로 수행하기 위하여 분과위원회를 설치ㆍ운영할 수 있다."⟩

/-- 제9조제2항. 설치 선언. -/
def «설치».«부동산 융ㆍ복합 협의체» : Institution .realtyServices :=
  ⟨"부동산 융ㆍ복합 협의체", "제9조제2항", .optional, "국토교통부장관은 제1항에 따른 시책의 수립ㆍ시행을 위하여 대통령령으로 정하는 바에 따라 관계 전문가로 구성된 부동산 융ㆍ복합 협의체를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 위원장을 총원에 포함한 부동산서비스산업 관련 위원회의 구성. -/
abbrev panel (chair members : Nat) : Prop :=
  chair = 1 ∧ chair ≤ members ∧ members ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 부동산서비스산업 진흥 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 부동산서비스산업 진흥 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제6조제2항. 부동산서비스산업정책위원회의 설치 및 구성 중 ‘20인 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제12조제2항. 전문인력의 육성 및 관리 등 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제12조제5항. 전문인력의 육성 및 관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제5항제2호. 전문인력의 육성 및 관리 등 중 ‘3개월 이상’. -/
abbrev bound12p5i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제13조의2제2항. 부동산서비스산업 빅데이터 플랫폼의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 우수서비스사업자의 인증취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제1항제2호. 우수서비스사업자의 인증취소 등 중 ‘3회 이상’. -/
abbrev bound16p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제17조제2항. 인증심사대행기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조. 심사대행기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조. 자료제출 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.RealtyServices
