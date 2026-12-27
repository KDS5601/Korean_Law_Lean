import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역특화작목 연구개발 및 육성에 관한 법률 -/

namespace KoreanLaw.SpecialtyCrops

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지역특화작목» : LegalTerm .specialtyCrops :=
  ⟨"지역특화작목", "제2조제1호", "“지역특화작목”이란 지역별로 고유한 자연환경과 사회적, 지리적 여건에 특화되어 생산되는 농축산물과 부산물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역특화작목산업» : LegalTerm .specialtyCrops :=
  ⟨"지역특화작목산업", "제2조제2호", "“지역특화작목산업”이란 지역특화작목을 생산하거나 가공ㆍ유통ㆍ판매하는 등 지역특화작목과 관련된 재화 또는 용역을 제공하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지역특화작목연구기관» : LegalTerm .specialtyCrops :=
  ⟨"지역특화작목연구기관", "제2조제3호", "“지역특화작목연구기관”이란 「농촌진흥법」 제3조에 따른 지방농촌진흥기관 등 지역특화작목에 관한 연구개발 및 기술보급 등을 하는 기관으로서 대통령령으로 정하는 기관을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기술이전» : LegalTerm .specialtyCrops :=
  ⟨"기술이전", "제2조제4호", "“기술이전”이란 양도, 실시권 허락, 기술지도, 공동연구, 합작투자 또는 인수ㆍ합병 등의 방법으로 지역특화작목 관련 기술이 기술보유자(해당 기술을 처분할 권한이 있는 자를 포함한다)로부터 그 외의 자에게 이전되는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업화» : LegalTerm .specialtyCrops :=
  ⟨"사업화", "제2조제5호", "“사업화”란 지역특화작목 관련 기술을 이용하여 제품을 개발ㆍ생산 또는 유통ㆍ판매하거나 그 과정의 관련 기술을 향상시키는 것을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«지역특화작목위원회» : Institution .specialtyCrops :=
  ⟨"지역특화작목위원회", "제6조제1항", .required, "지역특화작목의 연구개발 및 육성 등을 위한 다음 각 호의 사항을 심의ㆍ조정하기 위하여 농촌진흥청에 지역특화작목위원회(이하 “위원회”라 한다)를 둔다.\n1. 종합계획과 시행계획의 수립ㆍ시행에 관한 사항\n2. 제8조에 따른 지역특화작목 연구개발 및 육성에 관한 장기 발전계획에 관한 사항\n3. 그 밖에 농촌진흥청장이 위원회의 목적 수행을 위하여 필요하다고 인정하는 사항"⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«지역특화작목발전협회» : Institution .specialtyCrops :=
  ⟨"지역특화작목발전협회", "제15조제1항", .required, "지역특화작목 발전을 위하여 지역특화작목발전협회(이하 “협회”라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 지역특화작목위원회 심의를 거치는 5년 단위 종합계획과 매년 수립ㆍ시행하는 연도별 계획을 구별한다. -/
abbrev planningDuty (deliberated masterPlan annualPlan implemented : Prop)
    (masterYears annualYears : Nat) : Prop :=
  deliberated ∧ masterYears = 5 ∧ masterPlan ∧ annualYears = 1 ∧ annualPlan ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제1항. 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제2항. 지역특화작목위원회 중 ‘30명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제6조제4항. 지역특화작목위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제2항. 발전계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조제1항. 실천계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 실천계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조제3항. 실천계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual9p3 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.SpecialtyCrops
