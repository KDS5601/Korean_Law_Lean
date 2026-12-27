import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 조경진흥법 -/

namespace KoreanLaw.Landscaping

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«조경» : LegalTerm .landscaping :=
  ⟨"조경", "제2조제1호", "“조경”이란 토지나 시설물을 대상으로 인문적, 과학적 지식을 응용하여 경관을 생태적, 기능적, 심미적으로 조성하기 위하여 계획ㆍ설계ㆍ시공ㆍ관리하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«조경사업자» : LegalTerm .landscaping :=
  ⟨"조경사업자", "제2조제2호", "“조경사업자”란 「건설산업기본법」 제9조, 「기술사법」 제5조의7 및 제6조, 「엔지니어링산업 진흥법」 제21조에 따라 등록 또는 신고를 하고 조경사업을 하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«조경기술자» : LegalTerm .landscaping :=
  ⟨"조경기술자", "제2조제3호", "“조경기술자”란 「국가기술자격법」에 따라 조경분야에서 국가기술자격을 취득한 자 또는 조경분야에 종사하는 자로서 「건설기술 진흥법」 제21조에 따라 신고한 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«조경진흥시설» : LegalTerm .landscaping :=
  ⟨"조경진흥시설", "제2조제4호", "“조경진흥시설”이란 조경사업자와 그 지원시설 등을 집중적으로 유치함으로써 조경사업자의 영업 활동을 지원하기 위하여 제7조에 따라 지정된 시설물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«조경진흥단지» : LegalTerm .landscaping :=
  ⟨"조경진흥단지", "제2조제5호", "“조경진흥단지”란 조경사업자와 그 지원시설 등을 집중적으로 유치함으로써 조경분야를 활성화하기 위하여 제8조에 따라 지정되거나 조성된 지역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«발주청» : LegalTerm .landscaping :=
  ⟨"발주청", "제2조제6호", "“발주청”이란 조경사업을 발주하는 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 국가 및 지방자치단체\n나. 「공공기관의 운영에 관한 법률」 제2조제1항에 따른 공공기관\n다. 「사회기반시설에 대한 민간투자법」 제2조제7호에 따른 사업시행자 또는 사업시행자로부터 사업의 시행을 위탁받은 자. 다만, 사업의 시행을 위탁받은 자는 해당 사업시행자가 자본금의 2분의 1 이상을 출자한 자로서 관계 중앙행정기관의 장으로부터 발주청이 되는 것을 승인받은 자로 한정한다.\n라. 그 밖에 「지방공기업법」 제49조에 따른 지방공사 및 같은 법 제76조에 따른 지방공단 등 대통령령으로 정하는 자"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획의 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제3항. 기본계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 전문인력의 양성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제5항. 전문인력의 양성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조. 진흥시설 및 진흥단지의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제4항. 조경지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제4항제4호. 조경지원센터의 지정 등 중 ‘1년 이상’. -/
abbrev bound11p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제18조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Landscaping
