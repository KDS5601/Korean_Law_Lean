import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 문화다양성의 보호와 증진에 관한 법률 -/

namespace KoreanLaw.CulturalDiversity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«문화다양성» : LegalTerm .culturalDiversity :=
  ⟨"문화다양성", "제2조제1호", "\"문화다양성\"이란 집단과 사회의 문화가 집단과 사회 간 그리고 집단과 사회 내에 전하여지는 다양한 방식으로 표현되는 것을 말하며, 그 수단과 기법에 관계없이 인류의 문화유산이 표현, 진흥, 전달되는 데에 사용되는 방법의 다양성과 예술적 창작, 생산, 보급, 유통, 향유 방식 등에서의 다양성을 포함한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«문화적 표현» : LegalTerm .culturalDiversity :=
  ⟨"문화적 표현", "제2조제2호", "\"문화적 표현\"이란 개인, 집단, 사회의 창의성에서 비롯된 표현으로서 문화적 정체성에서 유래하거나 문화적 정체성을 표현하는 상징적 의미, 예술적 영역 및 문화적 가치를 지니는 것을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«문화다양성위원회» : Institution .culturalDiversity :=
  ⟨"문화다양성위원회", "제7조제1항", .required, "다음 각 호의 사항을 심의ㆍ조정하기 위하여 문화체육관광부장관 소속으로 문화다양성위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 기본계획의 수립 및 변경에 관한 사항\n2. 기본계획의 이행 평가에 관한 사항\n3. 제8조에 따른 문화다양성 실태조사에 관한 사항\n4. 제9조에 따른 연차보고에 관한 사항\n5. 문화다양성 보호와 증진을 위한 정책에 관한 관계 부처 간 협조 및 업무조정에 관한 사항\n6. 문화다양성 보호와 증진을 위한 정책과 관련한 국가 간 협력에 관한 사항\n7. 그 밖에 위원장이 문화다양성 보호와 증진을 위한 정책과 관련하여 위원회의 심의ㆍ조정이 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제1항. 문화다양성의 날부터 1주간의 문화다양성 주간. -/
abbrev diversityWeek (month day : Nat) : Prop :=
  month = 5 ∧ 21 ≤ day ∧ day ≤ 27

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 기본계획 등의 수립 및 시행 중 ‘4년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 4

/-- 제6조제2항. 기본계획 등의 수립 및 시행 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조제6항. 기본계획 등의 수립 및 시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 문화다양성위원회 중 ‘20명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제9조제1항. 연차보고 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 연차보고 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제11조제1항. 문화다양성의 날 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.CulturalDiversity
