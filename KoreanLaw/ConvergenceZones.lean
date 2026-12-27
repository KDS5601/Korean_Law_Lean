import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도심융합특구 조성 및 육성에 관한 특별법 -/

namespace KoreanLaw.ConvergenceZones

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도심융합특구» : LegalTerm .convergenceZones :=
  ⟨"도심융합특구", "제2조제1호", "“도심융합특구”란 지방 도시의 도심에 산업ㆍ주거ㆍ문화시설 등을 복합하여 조성하는 혁신공간으로서 제9조에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도심융합특구개발사업» : LegalTerm .convergenceZones :=
  ⟨"도심융합특구개발사업", "제2조제2호", "“도심융합특구개발사업”(이하 “특구개발사업”이라 한다)이란 도심융합특구를 개발하기 위하여 제15조에 따른 실시계획에 따라 시행되는 다음 각 목의 사업을 말한다.\n가. 도심융합특구의 육성 및 발전을 위한 산업ㆍ주거ㆍ문화시설 등의 용지조성사업 및 건축사업\n나. 도심융합특구를 혁신공간으로 조성하기 위한 업무ㆍ교육ㆍ연구시설 등의 용지조성사업 및 건축사업\n다. 도심융합특구의 기업 및 정주 환경 조성을 지원하는 도로 건설사업, 전기ㆍ통신ㆍ가스ㆍ용수 등의 수급시설사업, 하수도ㆍ폐기물처리시설 등의 건설사업 및 공원조성사업\n라. 그 밖에 가목부터 다목까지의 사업에 부대되는 사업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«도심융합특구연계사업» : LegalTerm .convergenceZones :=
  ⟨"도심융합특구연계사업", "제2조제3호", "“도심융합특구연계사업”(이하 “특구연계사업”이라 한다)이란 특구개발사업과 연계한 계획 수립 및 개발이 필요하다고 인정되어 제8조제3항에 따른 도심융합특구기본계획에 포함된 사업으로서 다음 각 목의 사업을 말한다.\n가. 「공공주택 특별법」에 따른 공공주택사업\n나. 「도시 및 주거환경정비법」에 따른 정비사업\n다. 「도시개발법」에 따른 도시개발사업\n라. 「도시재생 활성화 및 지원에 관한 특별법」에 따른 도시재생사업\n마. 「도시재정비 촉진을 위한 특별법」에 따른 재정비촉진사업\n바. 「산업입지 및 개발에 관한 법률」에 따른 산업단지개발사업\n사. 「역세권의 개발 및 이용에 관한 법률」에 따른 역세권개발사업\n아. 「혁신도시 조성 및 발전에 관한 특별법」에 따른 혁신도시개발사업\n자. 그 밖에 대통령령으로 정하는 사업"⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«사업협의체» : Institution .convergenceZones :=
  ⟨"사업협의체", "제18조제1항", .optional, "시ㆍ도지사등은 특구개발사업과 특구연계사업간의 연계ㆍ조정을 통한 도심융합특구의 체계적이고 유기적인 조성을 위하여 사업시행자와 특구연계사업 시행자가 참여하는 사업협의체를 구성ㆍ운영할 수 있다."⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«도심융합특구진흥재단» : Institution .convergenceZones :=
  ⟨"도심융합특구진흥재단", "제26조제1항", .qualified, "도심융합특구의 소재지를 관할하는 시ㆍ도지사는 도심융합특구의 효율적ㆍ체계적 관리 및 지속적인 발전을 위하여 도심융합특구진흥재단(이하 “재단”이라 한다)을 둘 수 있다. 다만, 해당 도심융합특구에 「혁신도시 조성 및 발전에 관한 특별법」 제47조의3에 따른 혁신도시 발전지원센터가 이미 설치되어 있는 경우에는 해당 혁신도시 발전지원센터를 재단으로 보고 재단의 기능을 수행하게 할 수 있다."⟩

/-- 제28조제1항. 설치 선언. -/
def «설치».«복합커뮤니티센터» : Institution .convergenceZones :=
  ⟨"복합커뮤니티센터", "제28조제1항", .optional, "도심융합특구의 소재지를 관할하는 시ㆍ도지사는 도심융합특구 내에서 주민자치센터, 도서관, 보육시설, 노인복지시설, 체육시설 등 행정서비스를 종합적으로 제공하는 복합커뮤니티센터를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 도심융합특구 종합발전계획의 수립 등. 10년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 10 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 도심융합특구 종합발전계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 10

/-- 제7조제2항. 도심융합특구 종합발전계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제7조제3항. 도심융합특구 종합발전계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p3 (years : Nat) : Prop :=
  years = 5

/-- 제8조제3항. 도심융합특구의 지정 신청 등 중 각 호의 결합(모두). -/
abbrev allItems8p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17 ∧ item18 ∧ item19

/-- 제9조제3항. 도심융합특구의 지정ㆍ변경지정 중 ‘30일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제5항. 도심융합특구의 지정ㆍ변경지정 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제3항. 도심융합특구 지정 등의 효과 중 ‘30일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제2항. 행위의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 도심융합특구의 지정해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항제1호. 도심융합특구의 지정해제 중 ‘3년 이내’. -/
abbrev bound13p1i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제4항. 특구개발사업의 시행자 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제4항제1호. 특구개발사업의 시행자 지정 중 ‘2년 이내’. -/
abbrev bound14p4i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제5항. 실시계획의 작성 및 승인 중 ‘14일 이상’. -/
abbrev bound15p5 (days : Nat) : Prop :=
  days ≥ 14

/-- 제18조제3항. 도심융합특구 사업협의체의 구성 등 중 ‘20인 이내’. -/
abbrev bound18p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제23조제3항. 준공인가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조제2항. 국유재산ㆍ공유재산의 처분 등 중 ‘20일 이내’. -/
abbrev bound35p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제35조제4항. 국유재산ㆍ공유재산의 처분 등 중 ‘50년 이내’. -/
abbrev bound35p4 (years : Nat) : Prop :=
  years ≤ 50

/-- 제44조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 벌칙 중 ‘2년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 2

/-- 제45조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제46조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ConvergenceZones
