import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 철도지하화 및 철도부지 통합개발에 관한 특별법 -/

namespace KoreanLaw.UndergroundRail

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«철도» : LegalTerm .undergroundRail :=
  ⟨"철도", "제2조제1호", "“철도”란 「철도의 건설 및 철도시설 유지관리에 관한 법률」 제2조제1호에 따른 철도를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«철도부지» : LegalTerm .undergroundRail :=
  ⟨"철도부지", "제2조제2호", "“철도부지”란 「철도의 건설 및 철도시설 유지관리에 관한 법률」 제2조제6호에 따른 철도시설이 위치한 부지와 대통령령으로 정하는 유휴부지를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«철도지하화통합개발» : LegalTerm .undergroundRail :=
  ⟨"철도지하화통합개발", "제2조제3호", "“철도지하화통합개발”이란 철도지하화사업과 철도부지개발사업을 통합하여 시행하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«철도지하화사업» : LegalTerm .undergroundRail :=
  ⟨"철도지하화사업", "제2조제4호", "“철도지하화사업”이란 「철도의 건설 및 철도시설 유지관리에 관한 법률」 제2조제2호에 따른 고속철도 및 같은 조 제4호에 따른 일반철도 중 제4조에 따른 철도지하화통합개발에 관한 종합계획에서 고시된 노선을 지하화하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«철도부지개발사업» : LegalTerm .undergroundRail :=
  ⟨"철도부지개발사업", "제2조제5호", "“철도부지개발사업”이란 철도부지 및 철도 주변지역의 개발을 위하여 시행되는 다음 각 목의 사업을 말한다.\n가. 「공공주택 특별법」 제2조제3호에 따른 공공주택사업\n나. 「도시개발법」 제2조제2호에 따른 도시개발사업\n다. 「역세권의 개발 및 이용에 관한 법률」 제2조제2호에 따른 역세권개발사업\n라. 그 밖에 대통령령으로 정하는 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제4항. 종합계획 수립일부터 타당성 검토 및 변경 재량. -/
abbrev revision (reviewed necessary mayChange : Prop) (years : Nat) : Prop :=
  years = 5 ∧ reviewed ∧ (necessary → mayChange)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 철도지하화통합개발에 관한 종합계획 수립 및 변경 중 ‘5년마다’. -/
abbrev cycle4p4 (years : Nat) : Prop :=
  years = 5

/-- 제5조. 종합계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제2항. 철도지하화통합개발 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제14조제1항. 국유재산의 출자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.UndergroundRail
