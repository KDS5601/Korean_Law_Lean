import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 남북관계 발전에 관한 법률 -/

namespace KoreanLaw.InterKoreanRelations

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제4조제1호. 정의 선언. -/
def «정의».«남북회담대표» : LegalTerm .interKoreanRelations :=
  ⟨"남북회담대표", "제4조제1호", "“남북회담대표”라 함은 특정한 목적을 위하여 정부를 대표하여 북한과의 교섭 또는 회담에 참석하거나 남북합의서에 서명 또는 가서명하는 권한을 가진 자를 말한다."⟩

/-- 제4조제2호. 정의 선언. -/
def «정의».«대북특별사절» : LegalTerm .interKoreanRelations :=
  ⟨"대북특별사절", "제4조제2호", "“대북특별사절”이라 함은 북한에서 행하여지는 주요 의식에 참석하거나 특정한 목적을 위하여 정부의 입장과 인식을 북한에 전하거나 이러한 행위와 관련하여 남북합의서에 서명 또는 가서명하는 권한을 가진 자를 말한다."⟩

/-- 제4조제3호. 정의 선언. -/
def «정의».«남북합의서» : LegalTerm .interKoreanRelations :=
  ⟨"남북합의서", "제4조제3호", "“남북합의서”라 함은 정부와 북한 당국간에 문서의 형식으로 체결된 모든 합의를 말한다."⟩

/-- 제4조제4호. 정의 선언. -/
def «정의».«군사분계선 일대» : LegalTerm .interKoreanRelations :=
  ⟨"군사분계선 일대", "제4조제4호", "“군사분계선 일대”라 함은 「군사기지 및 군사시설 보호법」 제2조제7호에 따른 민간인통제선 이북지역을 말한다."⟩

/-- 제4조제5호. 정의 선언. -/
def «정의».«전단등» : LegalTerm .interKoreanRelations :=
  ⟨"전단등", "제4조제5호", "“전단등”이라 함은 전단, 물품(광고선전물ㆍ인쇄물ㆍ보조기억장치 등을 포함한다), 금전 또는 그 밖의 재산상 이익을 말한다."⟩

/-- 제4조제6호. 정의 선언. -/
def «정의».«살포» : LegalTerm .interKoreanRelations :=
  ⟨"살포", "제4조제6호", "“살포”라 함은 선전, 증여 등을 목적으로 전단등을 「남북교류협력에 관한 법률」 제13조 또는 제20조에 따른 승인을 받지 아니하고 북한의 불특정 다수인에게 배부하거나 북한으로 이동(단순히 제3국을 거치는 전단등의 이동을 포함한다. 이하 같다)시키는 행위를 말한다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«남북관계발전위원회» : Institution .interKoreanRelations :=
  ⟨"남북관계발전위원회", "제14조제1항", .required, "기본계획, 그 밖에 남북관계 발전을 위한 중요사항을 심의하기 위하여 통일부에 남북관계발전위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제5항. 남북회담대표 또는 대북특별사절 복수 임명 시 서열과 수석 지정. -/
abbrev missionLead (ranked chiefDesignated : Prop) (appointees : Nat) : Prop :=
  appointees ≥ 2 → ranked ∧ chiefDesignated

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조제1항. 남북관계발전기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle13p1 (years : Nat) : Prop :=
  years = 5

/-- 제13조제3항. 남북관계발전기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems13p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제13조제5항제2호. 남북관계발전기본계획의 수립 중 ‘30일 이내’. -/
abbrev bound13p5i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의2제2항. 기본계획등의 평가 중 ‘매년’의 주기. -/
abbrev annual13s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제14조제2항. 남북관계발전위원회 중 ‘30인 이내’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제14조제3항. 남북관계발전위원회 중 ‘1명 이상’. -/
abbrev bound14p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제15조제5항. 남북회담대표의 임명 등 중 ‘2인 이상’. -/
abbrev bound15p5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제17조. 정부를 대표하는 행위금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.InterKoreanRelations
