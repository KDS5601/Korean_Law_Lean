import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전원개발촉진법 -/

namespace KoreanLaw.PowerDevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전원설비» : LegalTerm .powerDevelopment :=
  ⟨"전원설비", "제2조제1호", "“전원설비(電源設備)”란 발전(發電)ㆍ송전(送電) 및 변전(變電)을 위한 전기사업용 전기설비와 그 부대시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전원개발사업» : LegalTerm .powerDevelopment :=
  ⟨"전원개발사업", "제2조제2호", "“전원개발사업”이란 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 전원설비를 설치ㆍ개량하는 사업\n나. 설치 중이거나 설치된 전원설비의 토지등을 취득하거나 사용권원(使用權原)을 확보하는 사업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전원개발사업 실시계획» : LegalTerm .powerDevelopment :=
  ⟨"전원개발사업 실시계획", "제2조제3호", "“전원개발사업 실시계획”이란 정부의 전력수급기본계획에 따른 전원개발사업의 실시에 관한 세부계획을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«토지등» : LegalTerm .powerDevelopment :=
  ⟨"토지등", "제2조제4호", "“토지등”이란 토지ㆍ건물 또는 토지에 정착한 물건과 이에 관한 소유권 외의 권리, 광업권, 어업권, 양식업권 및 물 사용에 관한 권리를 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«전원개발사업추진위원회» : Institution .powerDevelopment :=
  ⟨"전원개발사업추진위원회", "제4조제1항", .required, "전원개발사업에 관한 중요 사항을 심의하게 하기 위하여 기후에너지환경부에 전원개발사업추진위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제5조의3제1항. 설치 선언. -/
def «설치».«입지선정위원회» : Institution .powerDevelopment :=
  ⟨"입지선정위원회", "제5조의3제1항", .required, "전원개발사업자는 실시계획을 수립하기 위하여 송전 및 변전 설비의 입지를 선정하는 경우 대통령령으로 정하는 지방자치단체 소속 공무원, 주민대표, 관계 전문가 및 전원개발사업자를 포함하여 입지선정위원회를 구성하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제4항. 전원개발사업 예정구역에 대한 준용. -/
abbrev application (plannedDevelopmentZone articleSevenApplies : Prop) : Prop :=
  plannedDevelopmentZone → articleSevenApplies

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 전원개발사업 실시계획의 승인 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제6항. 전원개발사업 실시계획의 승인 중 ‘30일 이내’. -/
abbrev bound5p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조. 관계 행정기관의 허가 사항에 관한 협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.PowerDevelopment
