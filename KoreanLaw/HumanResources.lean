import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인적자원개발 기본법 -/

namespace KoreanLaw.HumanResources

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인적자원» : LegalTerm .humanResources :=
  ⟨"인적자원", "제2조제1호", "\"인적자원\"이라 함은 국민 개개인ㆍ사회 및 국가의 발전에 필요한 지식ㆍ기술ㆍ태도 등 인간이 지니는 능력과 품성을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«인적자원개발» : LegalTerm .humanResources :=
  ⟨"인적자원개발", "제2조제2호", "\"인적자원개발\"이라 함은 국가ㆍ지방자치단체ㆍ교육기관ㆍ연구기관ㆍ기업 등이 인적자원을 양성ㆍ배분ㆍ활용하고, 이와 관련되는 사회적 규범과 네트워크를 형성하기 위한 각종 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«인적자원개발사업» : LegalTerm .humanResources :=
  ⟨"인적자원개발사업", "제2조제3호", "\"인적자원개발사업\"이라 함은 중앙행정기관과 지방자치단체가 인적자원개발을 위하여 예산 또는 기금으로 지원하는 사업을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«국가인적자원위원회» : Institution .humanResources :=
  ⟨"국가인적자원위원회", "제7조제1항", .required, "정부는 주요 인적자원개발정책을 조정하고 인적자원개발과 관련된 예산의 효율적인 운용 등에 관한 사항을 심의하기 위하여 국가인적자원위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제7조제8항. 설치 선언. -/
def «설치».«추진본부» : Institution .humanResources :=
  ⟨"추진본부", "제7조제8항", .required, "위원회의 사무를 지원하고 인적자원개발 사무를 담당하기 위하여 교육부에 인적자원개발정책 추진본부를 두며, 그 본부장이 위원회의 간사가 된다. 추진본부의 구성 및 운영에 관하여 필요한 사항은 대통령령으로 정한다."⟩

/-- 제7조제9항. 설치 선언. -/
def «설치».«운영위원회» : Institution .humanResources :=
  ⟨"운영위원회", "제7조제9항", .required, "위원회에 상정할 안건을 미리 검토하고 위원회 운영에 관한 사항을 심의하기 위하여 위원회에 운영위원회를 두고, 위원회가 위임한 안건을 심의하기 위하여 위원회에 특별위원회를 둔다. 이 경우 위원회의 심의사항을 전문적으로 검토하기 위하여 운영위원회에 분야별 전문위원회를 둘 수 있다."⟩

/-- 제7조제9항. 설치 선언. -/
def «설치».«특별위원회» : Institution .humanResources :=
  ⟨"특별위원회", "제7조제9항", .required, "위원회에 상정할 안건을 미리 검토하고 위원회 운영에 관한 사항을 심의하기 위하여 위원회에 운영위원회를 두고, 위원회가 위임한 안건을 심의하기 위하여 위원회에 특별위원회를 둔다. 이 경우 위원회의 심의사항을 전문적으로 검토하기 위하여 운영위원회에 분야별 전문위원회를 둘 수 있다."⟩

/-- 제7조제9항. 설치 선언. -/
def «설치».«전문위원회» : Institution .humanResources :=
  ⟨"전문위원회", "제7조제9항", .optional, "위원회에 상정할 안건을 미리 검토하고 위원회 운영에 관한 사항을 심의하기 위하여 위원회에 운영위원회를 두고, 위원회가 위임한 안건을 심의하기 위하여 위원회에 특별위원회를 둔다. 이 경우 위원회의 심의사항을 전문적으로 검토하기 위하여 운영위원회에 분야별 전문위원회를 둘 수 있다."⟩

/-- 제7조의3제1항. 설치 선언. -/
def «설치».«지역인적자원개발협의회» : Institution .humanResources :=
  ⟨"지역인적자원개발협의회", "제7조의3제1항", .optional, "지방자치단체의 장은 제4조제2항에 따른 지역인적자원개발 시책의 수립ㆍ시행에 필요한 사항을 심의하기 위하여 지역인적자원개발협의회(이하 \"협의회\"라 한다)를 구성할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 다른 법률과의 관계. -/
abbrev priority (humanResourceDevelopment thisActFirst : Prop) : Prop :=
  humanResourceDevelopment → thisActFirst

/-- 제4조제1항. 국가 등의 책무. -/
abbrev support (state comprehensivePolicy administrativeSupportPlan financialSupportPlan : Prop) : Prop :=
  state → comprehensivePolicy ∧ administrativeSupportPlan ∧ financialSupportPlan

/-- 제5조제2항. 인적자원개발기본계획 등의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound5p2 (years : Nat) : Prop := years = 5

/-- 제5조제5항. 인적자원개발기본계획 등의 수립 중 각 호의 결합(모두). -/
abbrev items5p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제7항. 인적자원개발기본계획 등의 수립 중 주기 ‘매년’. -/
def intervalYears5p7 : Nat := 1

/-- 제5조의2. 국회에 대한 보고 중 주기 ‘매년’. -/
def intervalYears5s2 : Nat := 1

/-- 제7조제4항. 국가인적자원위원회 중 수치 기준 ‘30인 이내’. -/
abbrev bound7p4 (people : Nat) : Prop := people ≤ 30

/-- 제9조제5항. 위원회의 특정평가 등 중 주기 ‘매년’. -/
def intervalYears9p5 : Nat := 1

/-- 제14조제3항. 인적자원개발 우수기관 등에 대한 인증 중 각 호의 결합(어느 하나). -/
abbrev items14p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.HumanResources
