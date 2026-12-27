import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 노동감독관 직무집행법 -/

namespace KoreanLaw.LaborInspection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«노동감독관» : LegalTerm .laborInspection :=
  ⟨"노동감독관", "제2조제1호", "\"노동감독관\"이란 다음 각 목의 구분에 따른 사람을 말한다.\n가. \"중앙노동감독관\"이란 고용노동부와 그 소속기관에서 이 법에 따른 직무를 담당하는 사람을 말한다.\n나. \"지방노동감독관\"이란 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 \"시ㆍ도\"라 한다)에서 이 법에 따른 직무를 담당하는 사람을 말한다."⟩

/-- 제2조제1호가목. 정의 선언. -/
def «정의».«중앙노동감독관» : LegalTerm .laborInspection :=
  ⟨"중앙노동감독관", "제2조제1호가목", "\"중앙노동감독관\"이란 고용노동부와 그 소속기관에서 이 법에 따른 직무를 담당하는 사람을 말한다."⟩

/-- 제2조제1호나목. 정의 선언. -/
def «정의».«지방노동감독관» : LegalTerm .laborInspection :=
  ⟨"지방노동감독관", "제2조제1호나목", "\"지방노동감독관\"이란 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 \"시ㆍ도\"라 한다)에서 이 법에 따른 직무를 담당하는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«노동 관계 법령» : LegalTerm .laborInspection :=
  ⟨"노동 관계 법령", "제2조제2호", "\"노동 관계 법령\"이란 「근로기준법」, 「최저임금법」, 「산업안전보건법」, 그 밖에 「사법경찰관리의 직무를 수행할 자와 그 직무범위에 관한 법률」 제6조의2제1항에서 정한 법률과 그 하위법령을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사업장 감독» : LegalTerm .laborInspection :=
  ⟨"사업장 감독", "제2조제3호", "\"사업장 감독\"이란 사업 또는 사업장을 대상으로 노동감독관이 근로조건의 기준 확보, 산업재해 예방 및 조치 등을 위하여 사업장, 기숙사, 그 밖의 부속건물 등 제9조제1항 각 호에 따른 장소를 현장조사하고, 노동 관계 법령 준수 여부를 점검하며, 법 위반 사항을 시정하도록 하거나 행정처분 또는 사법처리하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«신고사건» : LegalTerm .laborInspection :=
  ⟨"신고사건", "제2조제4호", "\"신고사건\"이란 사업 또는 사업장에서 노동 관계 법령의 위반행위로 권익을 침해당한 자 또는 제3자가 그 위반사항에 대하여 문자ㆍ구술ㆍ전화ㆍ우편ㆍ전자우편 및 그 밖의 방법으로 진정, 청원, 탄원, 고소, 고발 등을 한 사건을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제1항. 현직ㆍ전직 중앙노동감독관의 직무상 비밀 공개ㆍ누설 금지. -/
abbrev secrecy (currentInspector formerInspector disclosed leaked : Prop) : Prop :=
  currentInspector ∨ formerInspector → ¬disclosed ∧ ¬leaked

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제17조제1항. 사업장 감독 종합시행계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual17p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조제1항. 연례보고서 발간 중 ‘매년’의 주기. -/
abbrev annual19p1 (years : Nat) : Prop :=
  years = 1

/-- 제28조제1항. 권한의 위임과 지방노동감독관 중 ‘30명 미만’. -/
abbrev bound28p1 (people : Nat) : Prop :=
  people < 30

/-- 제28조제9항. 권한의 위임과 지방노동감독관 중 ‘매년’의 주기. -/
abbrev annual28p9 (years : Nat) : Prop :=
  years = 1

/-- 제31조제1항. 징계의 요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 노동감독관에 대한 교육 중 ‘매년’의 주기. -/
abbrev annual35p1 (years : Nat) : Prop :=
  years = 1

/-- 제39조제2항. 자료 제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation39p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LaborInspection
