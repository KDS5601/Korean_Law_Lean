import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 마을기업 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.VillageEnterprises

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«마을기업» : LegalTerm .villageEnterprises :=
  ⟨"마을기업", "제2조제1호", "\"마을기업\"이란 마을주민이 주도하여 지역자원을 활용한 수익사업을 통하여 소득과 일자리를 창출하고 지역 문제를 자발적으로 해결하는 사업체로서 제11조에 따라 지정된 기업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«마을주민» : LegalTerm .villageEnterprises :=
  ⟨"마을주민", "제2조제2호", "\"마을주민\"이란 마을기업이 소재하고 활동하는 「지방자치법」 제2조제1항제2호에 따른 시ㆍ군ㆍ구의 구역 안에 주소를 가진 자를 말하며, 그 구체적인 기준은 대통령령으로 정한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«중앙마을기업육성ㆍ지원위원회» : Institution .villageEnterprises :=
  ⟨"중앙마을기업육성ㆍ지원위원회", "제9조제1항", .qualified, "마을기업의 육성 및 지원에 관한 정책의 효율적인 추진을 위하여 행정안전부에 중앙마을기업육성ㆍ지원위원회(이하 \"중앙위원회\"라 한다)를 둘 수 있다. 다만, 중앙위원회의 기능을 담당하기에 적합한 다른 위원회가 있는 경우에는 대통령령으로 정하는 바에 따라 그 위원회가 중앙위원회의 기능을 대신할 수 있다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«시ㆍ도 마을기업육성ㆍ지원위원회» : Institution .villageEnterprises :=
  ⟨"시ㆍ도 마을기업육성ㆍ지원위원회", "제10조제1항", .qualified, "시ㆍ도지사는 시행계획과 관할 구역 내 마을기업의 지원시책 등의 심의를 위하여 시ㆍ도에 시ㆍ도 마을기업육성ㆍ지원위원회를 둘 수 있다. 다만, 대통령령으로 정하는 조건을 충족하는 다른 조직이 있는 경우에는 그 조직이 시ㆍ도 마을기업육성ㆍ지원위원회의 기능을 대신할 수 있다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«마을기업협회» : Institution .villageEnterprises :=
  ⟨"마을기업협회", "제17조제1항", .optional, "마을기업은 마을기업의 건전한 발전과 경쟁력 강화 등을 위하여 마을기업협회를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 행정안전부장관의 마을기업 육성·지원 기본계획 수립 및 시행 주기. -/
abbrev basicPlan (adopted implemented : Prop) (intervalYears : Nat) : Prop :=
  adopted ∧ implemented ∧ intervalYears = 5

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제7조제1항. 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 시행계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제8조제1항. 실태조사 중 ‘2년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 2

/-- 제8조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 마을기업의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제13조제1항. 마을기업의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제22조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.VillageEnterprises
