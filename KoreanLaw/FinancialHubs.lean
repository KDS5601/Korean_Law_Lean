import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 금융중심지의 조성과 발전에 관한 법률 -/

namespace KoreanLaw.FinancialHubs

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융중심지» : LegalTerm .financialHubs :=
  ⟨"금융중심지", "제2조제1호", "“금융중심지”란 다수의 금융기관들이 자금의 조달, 거래, 운용 및 그 밖의 금융거래를 할 수 있는 국내 금융거래 및 국제 금융거래의 중심지를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국내 금융기관» : LegalTerm .financialHubs :=
  ⟨"국내 금융기관", "제2조제2호", "“국내 금융기관”이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「금융위원회의 설치 등에 관한 법률」 제38조제1호부터 제9호까지에 따른 기관\n나. 금융업 또는 금융 관련 업무를 국내에서 영위하는 자로서 대통령령으로 정하는 자"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«외국 금융기관» : LegalTerm .financialHubs :=
  ⟨"외국 금융기관", "제2조제3호", "“외국 금융기관”이란 외국 법령에 따라 설립되어 외국에서 금융업을 영위하는 자를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«금융중심지추진위원회» : Institution .financialHubs :=
  ⟨"금융중심지추진위원회", "제6조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 금융위원회 소속으로 금융중심지추진위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획의 수립과 변경\n2. 금융중심지의 조성과 발전에 관한 중요 정책의 수립\n3. 금융중심지의 조성과 발전에 관한 관계 행정기관 등의 의견 조정\n4. 금융중심지의 조성과 발전에 관련된 정책의 추진상황 점검\n5. 제13조제3항에 따라 보고 받은 경영환경 개선에 관한 사항의 처리현황과 실적의 점검 및 법령ㆍ제도의 개선방안에 관한 검토\n6. 그 밖에 금융중심지의 조성과 발전에 필요한 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«금융중심지지원센터» : Institution .financialHubs :=
  ⟨"금융중심지지원센터", "제13조제1항", .required, "다음 각 호의 업무를 종합적으로 수행하기 위하여 금융 관련 업무의 전문성 등을 고려하여 대통령령으로 정하는 기관이나 단체에 금융중심지지원센터를 둔다.\n1. 국내 금융기관의 해외 진출 지원\n2. 외국 금융기관의 국내 진입 지원\n3. 국내 금융기관 및 외국 금융기관의 국내에서의 금융업 영위와 관련된 경영환경 개선에 관한 사항의 처리"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획의 수립 등. 3년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 3 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 국가의 기본책무 중 ‘매년’의 주기. -/
abbrev annual3p2 (years : Nat) : Prop :=
  years = 1

/-- 제4조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제5조제1항. 기본계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제6조제2항. 금융중심지추진위원회 중 ‘30인 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제6조제4항. 금융중심지추진위원회 중 ‘10인 이내’. -/
abbrev bound6p4 (people : Nat) : Prop :=
  people ≤ 10

/-- 제10조제2항. 금융전문인력의 양성 중 ‘매년’의 주기. -/
abbrev annual10p2 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.FinancialHubs
