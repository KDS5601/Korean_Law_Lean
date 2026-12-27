import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수자원의 조사ㆍ계획 및 관리에 관한 법률 -/

namespace KoreanLaw.WaterResources

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수자원» : LegalTerm .waterResources :=
  ⟨"수자원", "제2조제1호", "“수자원”이란 인간의 생활이나 경제활동 및 자연환경 유지 등을 하는 데 이용할 수 있는 자원으로서의 물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«물순환» : LegalTerm .waterResources :=
  ⟨"물순환", "제2조제2호", "“물순환”이란 강수(降水)가 지표수(地表水)와 지하수(地下水)로 되어 하천ㆍ호수ㆍ늪ㆍ바다 등으로 흐르거나 저장되었다가 증발하여 다시 강수로 되는 연속된 흐름을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수문조사» : LegalTerm .waterResources :=
  ⟨"수문조사", "제2조제3호", "“수문조사”(水文調査)란 하천(「하천법」 제2조제1호에 따른 하천을 말한다. 이하 같다)ㆍ호수ㆍ늪의 수위, 유량(취수량, 방류수량을 포함한다), 유사량(流砂量) 및 하천유역의 강수량, 증발산량(蒸發散量), 토양수분 함유량에 관하여 과학적인 방법으로 관찰ㆍ측정ㆍ조사ㆍ분석하는 것을 말한다. 다만, 「기상관측표준화법」 등 기상 관계 법률에 따른 기상관측은 제외한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«수자원위성» : LegalTerm .waterResources :=
  ⟨"수자원위성", "제2조제3호의2", "“수자원위성”이란 수문조사의 실시, 수문조사 정보의 수집 및 배포 등을 위하여 운영하는 인공위성으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수자원시설» : LegalTerm .waterResources :=
  ⟨"수자원시설", "제2조제4호", "“수자원시설”이란 수자원의 보전ㆍ이용 및 개발과 재해의 경감ㆍ예방을 위하여 설치하는 다음 각 목의 시설을 말한다.\n가. 제방ㆍ하구둑ㆍ홍수조절지ㆍ방수로 등 하천의 기능을 보전하고 효용을 증진하며 홍수피해를 줄이기 위하여 설치하는 시설\n나. 댐, 보(洑), 해수담수화 시설 및 지하수자원확보 시설 등 수자원의 종합적인 이용ㆍ개발을 위하여 설치하는 시설\n다. 가목 또는 나목의 시설과 연계된 친수이용을 위하여 설치하는 시설\n라. 그 밖에 대통령령으로 정하는 시설"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수자원관리기술» : LegalTerm .waterResources :=
  ⟨"수자원관리기술", "제2조제5호", "“수자원관리기술”이란 수자원의 체계적 보전ㆍ이용 및 개발, 홍수ㆍ가뭄 등 수자원 관련 재해의 경감 및 예방, 그 밖에 수자원을 기반으로 한 자연 및 인문 환경의 증진을 위한 활동에 관한 기술을 말한다."⟩

/-- 제18조제4항. 설치 선언. -/
def «설치».«하천유역관리협의회» : Institution .waterResources :=
  ⟨"하천유역관리협의회", "제18조제4항", .optional, "기후에너지환경부장관은 하천유역수자원관리계획의 수립ㆍ변경에 지역주민 등의 의견을 반영하기 위하여 대통령령으로 정하는 바에 따라 하천유역별로 하천유역관리협의회를 구성ㆍ운영할 수 있다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«국가수자원관리위원회» : Institution .waterResources :=
  ⟨"국가수자원관리위원회", "제29조제1항", .required, "국가 수자원정책에 관한 다음 각 호의 사항을 심의하게 하기 위하여 기후에너지환경부에 국가수자원관리위원회를 둔다.\n1. 수자원계획의 수립ㆍ변경에 관한 사항\n2. 수자원의 조사 및 수자원 관리에 관한 사항으로서 대통령령으로 정하는 사항\n3. 이 법 또는 다른 법령에 따라 국가수자원관리위원회의 기능으로 되어 있는 사항"⟩

/-- 제32조제1항. 설치 선언. -/
def «설치».«지역수자원관리위원회» : Institution .waterResources :=
  ⟨"지역수자원관리위원회", "제32조제1항", .required, "지역 수자원정책에 관한 제29조제1항 각 호의 사항을 심의하게 하기 위하여 특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도(이하 “시ㆍ도”라 한다)에 지역수자원관리위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조제2항. 국가수자원관리위원회 구성. -/
abbrev officers (seats chairs vice : Nat) : Prop :=
  chairs = 1 ∧ vice = 1 ∧ 2 ≤ seats ∧ seats ≤ 50

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제3항. 수문조사의 실시 중 ‘5년마다’. -/
abbrev cycle9p3 (years : Nat) : Prop :=
  years = 5

/-- 제10조제1항. 하천시설에서의 수문조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 수자원장기종합계획 중 ‘5년마다’. -/
abbrev cycle17p2 (years : Nat) : Prop :=
  years = 5

/-- 제18조제2항. 하천유역수자원관리계획 중 ‘5년마다’. -/
abbrev cycle18p2 (years : Nat) : Prop :=
  years = 5

/-- 제19조제2항. 지역수자원관리계획 중 ‘5년마다’. -/
abbrev cycle19p2 (years : Nat) : Prop :=
  years = 5

/-- 제20조제3항. 특정하천유역치수계획 중 ‘5년마다’. -/
abbrev cycle20p3 (years : Nat) : Prop :=
  years = 5

/-- 제29조제2항. 국가수자원관리위원회 중 ‘50명 이내’. -/
abbrev bound29p2 (people : Nat) : Prop :=
  people ≤ 50

/-- 제29조제4항제3호. 국가수자원관리위원회 중 ‘10년 이상’. -/
abbrev bound29p4i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제30조제1항. 국가수자원관리위원회 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조. 위원의 해임 및 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제2항. 지역수자원관리위원회 중 ‘30명 이내’. -/
abbrev bound32p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제35조제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조. 벌칙 중 ‘2년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조. 벌칙 중 ‘1년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제42조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.WaterResources
