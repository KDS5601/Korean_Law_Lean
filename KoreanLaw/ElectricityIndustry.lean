import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전기산업발전기본법 -/

namespace KoreanLaw.ElectricityIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전기» : LegalTerm .electricityIndustry :=
  ⟨"전기", "제2조제1호", "\"전기\"란 전자(電子)의 이동으로 생기는 에너지의 한 형태로서 빛ㆍ힘 또는 에너지로 변환ㆍ응용ㆍ이용되는 현상을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전기산업» : LegalTerm .electricityIndustry :=
  ⟨"전기산업", "제2조제2호", "\"전기산업\"이란 전기의 생산ㆍ공급ㆍ이용 및 관리 등에 관한 산업과 그 밖에 설계ㆍ제조ㆍ공사ㆍ감리ㆍ안전관리ㆍ진단 등과 관련된 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전기기술» : LegalTerm .electricityIndustry :=
  ⟨"전기기술", "제2조제3호", "\"전기기술\"이란 전기적인 현상을 이용하여 전기의 생산ㆍ공급ㆍ이용 및 관리 등에 적용되는 기술을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전기설비» : LegalTerm .electricityIndustry :=
  ⟨"전기설비", "제2조제4호", "\"전기설비\"란 전기의 생산ㆍ공급ㆍ이용 및 관리 등을 위하여 사용되는 기계ㆍ기구ㆍ전선로 및 그 밖에 필요한 설비를 말한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«대한전기산업연합회» : Institution .electricityIndustry :=
  ⟨"대한전기산업연합회", "제17조제1항", .required, "전기산업 관련 사업자ㆍ기관ㆍ단체 등은 전기산업의 건전한 발전을 도모하고 효율적인 업무 수행을 위하여 기후에너지환경부장관의 인가를 받아 대한전기산업연합회(이하 \"연합회\"라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 국가의 책무. -/
abbrev development (state sustainablePolicy administrativeSupportEffort financialSupportEffort : Prop) : Prop :=
  state → sustainablePolicy ∧ administrativeSupportEffort ∧ financialSupportEffort

/-- 제5조제1항. 전기의 날 제정 및 운영. -/
abbrev annualDay (month day : Nat) : Prop :=
  month = 4 ∧ day = 10

/-- 제7조제1항. 전기산업발전기본계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 전기산업발전기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

end KoreanLaw.ElectricityIndustry
