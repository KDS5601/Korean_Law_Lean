import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 습지보전법 -/

namespace KoreanLaw.Wetlands

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«습지» : LegalTerm .wetlands :=
  ⟨"습지", "제2조제1호", "\"습지\"란 담수(淡水: 민물), 기수(汽水: 바닷물과 민물이 섞여 염분이 적은 물) 또는 염수(鹽水: 바닷물)가 영구적 또는 일시적으로 그 표면을 덮고 있는 지역으로서 내륙습지 및 연안습지를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«내륙습지» : LegalTerm .wetlands :=
  ⟨"내륙습지", "제2조제2호", "\"내륙습지\"란 육지 또는 섬에 있는 호수, 못, 늪, 하천 또는 하구(河口) 등의 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연안습지» : LegalTerm .wetlands :=
  ⟨"연안습지", "제2조제3호", "\"연안습지\"란 만조(滿潮) 때 수위선(水位線)과 지면의 경계선으로부터 간조(干潮) 때 수위선과 지면의 경계선까지의 지역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«습지의 훼손» : LegalTerm .wetlands :=
  ⟨"습지의 훼손", "제2조제4호", "\"습지의 훼손\"이란 배수(排水), 매립 또는 준설 등의 방법으로 습지 원래의 형질을 변경하거나 습지에 시설이나 구조물을 설치하는 등의 방법으로 습지를 보전 목적 외의 용도로 사용하는 것을 말한다."⟩

/-- 제5조의2제1항. 설치 선언. -/
def «설치».«국가습지심의위원회» : Institution .wetlands :=
  ⟨"국가습지심의위원회", "제5조의2제1항", .required, "습지보전에 관한 다음 각 호의 사항을 심의하기 위하여 기후에너지환경부장관 소속으로 국가습지심의위원회(이하 이 조에서 \"위원회\"라 한다)를 둔다.\n1. 기본계획의 수립 및 변경\n2. 협약 당사국 총회에서 결정된 결의문과 권고사항의 실행\n3. 그 밖에 중요한 습지보전정책에 관한 사항으로서 기후에너지환경부장관이나 해양수산부장관이 심의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 습지조사 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제1항. 습지보전기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 습지보전기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조의2제2항. 국가습지심의위원회의 설치 등 중 ‘30명 이내’. -/
abbrev bound5s2p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제5조의2제4항. 국가습지심의위원회의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 습지지역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2항. 습지지역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 보전계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제13조제1항. 행위 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제5항. 행위 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조. 벌칙 중 ‘3년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조. 벌칙 중 ‘2년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Wetlands
