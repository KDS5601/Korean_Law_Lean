import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 배타적 경제수역에서의 외국인어업 등에 대한 주권적 권리의 행사에 관한 법률 -/

namespace KoreanLaw.ForeignFishing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«배타적 경제수역» : LegalTerm .foreignFishing :=
  ⟨"배타적 경제수역", "제2조제1호", "“배타적 경제수역”이란 「배타적 경제수역 및 대륙붕에 관한 법률」에 따라 설정된 수역(水域)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .foreignFishing :=
  ⟨"외국인", "제2조제2호", "“외국인”이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 대한민국 국적을 가지지 아니한 사람\n나. 외국의 법률에 따라 설립된 법인(대한민국의 법률에 따라 설립된 법인으로서 외국에 본점 또는 주된 사무소를 가진 법인이나 그 주식 또는 지분의 2분의 1 이상을 외국인이 소유하고 있는 법인을 포함한다)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«어업» : LegalTerm .foreignFishing :=
  ⟨"어업", "제2조제3호", "“어업”이란 수산동식물(水産動植物)을 포획ㆍ채취하거나 양식하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«어업활동» : LegalTerm .foreignFishing :=
  ⟨"어업활동", "제2조제4호", "“어업활동”이란 어업이나 어업에 관련된 탐색ㆍ집어(集魚), 어획물의 보관ㆍ저장ㆍ가공, 어획물 또는 그 제품의 운반, 선박에 필요한 물건의 보급 또는 그 밖에 해양수산부령으로 정하는 어업에 관련된 행위를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조. 준용을 포함한 허가사항 표지ㆍ허가증 비치 위반. -/
abbrev fineBound (applicable displayed certificateKept fine : Prop) (won : Nat) : Prop :=
  applicable ∧ (¬displayed ∨ ¬certificateKept) → fine ∧ won ≤ 2000000

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 허가기준 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제6조의2. 불법 어업활동 혐의 선박에 대한 정선명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 시험ㆍ연구 등을 위한 수산동식물 포획ㆍ채취 등의 승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조의2. 벌칙 중 ‘15억원 이하’(원 단위). -/
abbrev amount16s2 (won : Nat) : Prop :=
  won ≤ 1500000000

/-- 제17조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조. 벌칙 중 ‘6억원 이하’(원 단위). -/
abbrev amount17 (won : Nat) : Prop :=
  won ≤ 600000000

/-- 제17조의2. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount17s2 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제18조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제19조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제20조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제22조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare22 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제24조제2항. 담보금의 보관ㆍ국고귀속 및 반환 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.ForeignFishing
