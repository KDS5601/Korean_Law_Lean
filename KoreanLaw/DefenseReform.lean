import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국방개혁에 관한 법률 -/

namespace KoreanLaw.DefenseReform

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«국방개혁» : LegalTerm .defenseReform :=
  ⟨"국방개혁", "제3조제1호", "“국방개혁”이라 함은 정보ㆍ과학 기술을 토대로 국군조직의 능률성ㆍ경제성ㆍ미래지향성을 강화해 나가는 지속적인 과정으로서 전반적인 국방운영체제를 개선ㆍ발전시켜 나가는 것을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«국방운영체제» : LegalTerm .defenseReform :=
  ⟨"국방운영체제", "제3조제2호", "“국방운영체제”라 함은 군을 비롯하여 국방에 관련된 모든 조직을 관리ㆍ운영하는 법적ㆍ제도적 장치를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«군구조» : LegalTerm .defenseReform :=
  ⟨"군구조", "제3조제3호", "“군구조”라 함은 국방 및 군사임무 수행에 관련되는 전반적인 군사력의 조직 및 구성관계로서 육군ㆍ해군ㆍ공군이 상호 관련되는 체계를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«문민기반의 확대» : LegalTerm .defenseReform :=
  ⟨"문민기반의 확대", "제3조제4호", "“문민기반의 확대”라 함은 국방부가 효율적으로 군을 관리ㆍ지원하여야 한다는 원칙에 따라 국가의 국방정책을 군사적 측면에서 구현하고, 민간관료와 군인의 특수성ㆍ전문성이 상호균형과 조화를 이루는 가운데 국방정책결정 과정에 민간참여를 확대하는 것을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«전력체계» : LegalTerm .defenseReform :=
  ⟨"전력체계", "제3조제5호", "“전력체계”라 함은 전쟁을 수행할 목적과 기능을 갖는 무력 또는 군사력으로서 국방인력, 군사무기 체계, 장비, 전술교리, 군사훈련체계 및 기반시설 등이 통합된 전체 구조를 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«합동성» : LegalTerm .defenseReform :=
  ⟨"합동성", "제3조제6호", "“합동성”이라 함은 첨단 과학기술이 동원되는 미래전쟁의 양상에 따라 총체적인 전투력의 상승효과를 극대화하기 위하여 육군ㆍ해군ㆍ공군의 전력을 효과적으로 통합ㆍ발전시키는 것을 말한다."⟩

/-- 제6조. 설치 선언. -/
def «설치».«국방개혁위원회» : Institution .defenseReform :=
  ⟨"국방개혁위원회", "제6조", .required, "지속적이고 일관된 국방개혁을 추진하고 국방개혁과 관련된 중요 정책사항을 심의하기 위하여 국방부장관 소속하에 국방개혁위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 위원회의 구성. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 국방개혁기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제8조제1항. 위원회의 구성 중 ‘20인 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제9조제1항. 보고 등 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.DefenseReform
