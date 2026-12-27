import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공예문화산업 진흥법 -/

namespace KoreanLaw.Crafts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공예» : LegalTerm .crafts :=
  ⟨"공예", "제2조제1호", "“공예”란 문화적 요소가 반영된 기법, 기술, 소재(素材), 문양(文樣) 등을 바탕으로 기능성과 장식성을 추구하여 수작업(부분적으로 기계적 공정이 가미된 것을 포함한다)으로 물품을 만드는 일 또는 그 능력을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공예품» : LegalTerm .crafts :=
  ⟨"공예품", "제2조제2호", "“공예품”이란 공예의 결과물로서 실용적ㆍ예술적 가치가 있는 물품을 말하며, 우리 민족 고유의 전통적인 기술ㆍ기법이나 소재 등에 근거하여 제작한 전통공예의 제품과 현대적인 소재나 기술ㆍ기법을 활용하여 제작한 현대공예의 제품을 포함하여 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공예문화산업» : LegalTerm .crafts :=
  ⟨"공예문화산업", "제2조제3호", "“공예문화산업”이란 공예 또는 공예품(공예를 이용하여 경제적 부가가치를 창출하는 유ㆍ무형의 재화ㆍ서비스 및 그의 복합체를 말한다. 이하 같다)의 개발ㆍ창작ㆍ제작ㆍ유통ㆍ전시ㆍ소비ㆍ활용 등과 이와 관련된 산업을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«공예문화산업진흥위원회» : Institution .crafts :=
  ⟨"공예문화산업진흥위원회", "제6조제1항", .required, "공예문화산업의 진흥을 위한 다음 각 호의 사항을 심의하기 위하여 문화체육관광부에 공예문화산업진흥위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획 및 시행계획의 수립에 관한 사항\n2. 공예문화산업 관련 정책에 관한 평가 및 자문\n3. 그 밖에 문화체육관광부장관이 지정하거나 위원회의 목적 수행을 위하여 필요한 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 공예문화산업진흥위원회 위원장·부위원장을 포함한 인원 범위. -/
abbrev committee (chair deputy members : Nat) : Prop :=
  chair = 1 ∧ deputy = 1 ∧ 10 ≤ members ∧ members ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 공예문화산업진흥기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 공예문화산업진흥기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제3항. 공예문화산업진흥기본계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제5항. 공예문화산업진흥기본계획의 수립ㆍ시행 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 공예문화산업진흥위원회 중 ‘10명 이상 15명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 15

/-- 제7조제3항. 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 우수공예품의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제3항. 공예문화산업의 융합 및 연계 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation17p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Crafts
