import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 빈집 및 소규모주택 정비에 관한 특례법 -/

namespace KoreanLaw.VacantHomes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«빈집» : LegalTerm .vacantHomes :=
  ⟨"빈집", "제2조제1항제1호", "“빈집”이란 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수 또는 자치구의 구청장(이하 “시장ㆍ군수등”이라 한다)이 거주 또는 사용 여부를 확인한 날부터 1년 이상 아무도 거주 또는 사용하지 아니하는 주택을 말한다. 다만, 미분양주택 등 대통령령으로 정하는 주택은 제외한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«빈집정비사업» : LegalTerm .vacantHomes :=
  ⟨"빈집정비사업", "제2조제1항제2호", "“빈집정비사업”이란 빈집을 개량 또는 철거하거나 효율적으로 관리 또는 활용하기 위한 사업을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«소규모주택정비사업» : LegalTerm .vacantHomes :=
  ⟨"소규모주택정비사업", "제2조제1항제3호", "“소규모주택정비사업”이란 이 법에서 정한 절차에 따라 노후ㆍ불량건축물의 밀집 등 대통령령으로 정하는 요건에 해당하는 지역 또는 가로구역(街路區域)에서 시행하는 다음 각 목의 사업을 말한다.\n가. 자율주택정비사업: 단독주택, 다세대주택 및 연립주택을 스스로 개량 또는 건설하기 위한 사업\n나. 가로주택정비사업: 가로구역에서 종전의 가로를 유지하면서 소규모로 주거환경을 개선하기 위한 사업\n다. 소규모재건축사업: 정비기반시설이 양호한 지역에서 소규모로 공동주택을 재건축하기 위한 사업. 이 경우 도심 내 주택공급을 활성화하기 위하여 다음 요건을 모두 갖추어 시행하는 소규모재건축사업을 “공공참여 소규모재건축활성화사업”(이하 “공공소규모재건축사업”이라 한다)이라 한다.\n1) 제10조제1항제1호에 따른 토지주택공사등이 제17조제3항에 따른 공동시행자, 제18조제1항에 따른 공공시행자 또는 제56조에 따른 사업대행자(이하 “공공시행자등”이라 한다)일 것\n2) 건설ㆍ공급되는 주택이 종전 세대수의 대통령령으로 정하는 비율 이상일 것. 다만, 제27조에 따른 통합심의를 거쳐 「국토의 계획 및 이용에 관한 법률」 제18조에 따른 도시ㆍ군기본계획 또는 정비기반시설 등 토지이용 현황 등을 고려하여 대통령령으로 정하는 비율 이상 건축할 수 없는 불가피한 사정이 있다고 인정하는 경우에는 그러하지 아니하다.\n라. 소규모재개발사업: 역세권 또는 준공업지역에서 소규모로 주거환경 또는 도시환경을 개선하기 위한 사업"⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«사업시행구역» : LegalTerm .vacantHomes :=
  ⟨"사업시행구역", "제2조제1항제4호", "“사업시행구역”이란 빈집정비사업 또는 소규모주택정비사업을 시행하는 구역을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«사업시행자» : LegalTerm .vacantHomes :=
  ⟨"사업시행자", "제2조제1항제5호", "“사업시행자”란 빈집정비사업 또는 소규모주택정비사업을 시행하는 자를 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«토지등소유자» : LegalTerm .vacantHomes :=
  ⟨"토지등소유자", "제2조제1항제6호", "“토지등소유자”란 다음 각 목에서 정하는 자를 말한다. 다만, 「자본시장과 금융투자업에 관한 법률」 제8조제7항에 따른 신탁업자(이하 “신탁업자”라 한다)가 사업시행자로 지정된 경우 토지등소유자가 소규모주택정비사업을 목적으로 신탁업자에게 신탁한 토지 또는 건축물에 대하여는 위탁자를 토지등소유자로 본다.\n가. 자율주택정비사업, 가로주택정비사업 또는 소규모재개발사업은 사업시행구역에 위치한 토지 또는 건축물의 소유자, 해당 토지의 지상권자\n나. 소규모재건축사업은 사업시행구역에 위치한 건축물 및 그 부속토지의 소유자"⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«주민합의체» : LegalTerm .vacantHomes :=
  ⟨"주민합의체", "제2조제1항제7호", "“주민합의체”란 제22조에 따라 토지등소유자가 소규모주택정비사업을 시행하기 위하여 결성하는 협의체를 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«빈집밀집구역» : LegalTerm .vacantHomes :=
  ⟨"빈집밀집구역", "제2조제1항제8호", "“빈집밀집구역”이란 빈집이 밀집한 지역을 관리하기 위하여 제4조제5항에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«소규모주택정비 관리지역» : LegalTerm .vacantHomes :=
  ⟨"소규모주택정비 관리지역", "제2조제1항제9호", "“소규모주택정비 관리지역”(이하 “관리지역”이라 한다)이란 노후ㆍ불량건축물에 해당하는 단독주택 및 공동주택과 신축 건축물이 혼재하여 광역적 개발이 곤란한 지역에서 정비기반시설과 공동이용시설의 확충을 통하여 소규모주택정비사업을 계획적ㆍ효율적으로 추진하기 위하여 제43조의2에 따라 소규모주택정비 관리계획이 승인ㆍ고시된 지역을 말한다."⟩

/-- 제27조제3항. 설치 선언. -/
def «설치».«공동위원회» : Institution .vacantHomes :=
  ⟨"공동위원회", "제27조제3항", .required, "시장ㆍ군수등은 통합심의를 하는 경우 다음 각 호의 어느 하나에 해당하는 위원회의 위원이 포함된 공동위원회를 구성하여야 한다. 이 경우 공동위원회의 구성에 관한 사항은 대통령령으로 정한다.\n1. 지방건축위원회\n2. 지방도시계획위원회\n3. 「경관법」 제29조제1항 본문에 따른 경관위원회(같은 항 단서에 따라 경관위원회의 기능을 대신하여 수행하는 경관과 관련된 위원회를 포함한다)\n4. 「교육환경 보호에 관한 법률」 제5조제1항에 따른 시ㆍ도교육환경보호위원회\n5. 「도시교통정비 촉진법」 제19조에 따른 교통영향평가심의위원회\n6. 「자연재해대책법」 제4조제8항에 따른 재해영향평가심의위원회\n7. 제1항제7호에 대하여 심의권한을 가진 관련 위원회"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제35조제3항. 제1항 또는 제2항 촉구 수령일부터 회답기한. -/
abbrev reply (owner firstDemand secondDemand replied : Prop) (days : Nat) : Prop :=
  owner ∧ (firstDemand ∨ secondDemand) → replied ∧ days ≤ 60

/-- 제58조. 이 조항이 열거한 대상자를 형법 제129조부터 제132조까지 적용할 때의 공무원 의제에 한정한다. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항제1호. ‘빈집’의 정의 중 ‘1년 이상’. -/
abbrev bound2p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제4조제1항. 빈집정비계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제1항. 빈집정비계획의 수립 중 ‘1년마다’. -/
abbrev cycle4p1n2 (years : Nat) : Prop :=
  years = 1

/-- 제4조제2항. 빈집정비계획의 수립 중 ‘14일 이상’. -/
abbrev bound4p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제4조제5항. 빈집정비계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제5조제1항. 빈집등 실태조사 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 빈집등에 관한 자료 또는 정보의 이용 및 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조. 빈집정비사업의 시행방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 빈집의 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 빈집의 철거 등 중 ‘60일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제11조제3항. 빈집의 철거 등 중 ‘1회 이상’. -/
abbrev bound11p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제11조제5항. 빈집의 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조의2제2항. 빈집의 매입 중 ‘30일 이내’. -/
abbrev bound11s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제2항. 사업시행계획인가 중 ‘60일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제15조제3항. 빈집정보시스템의 구축 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제1항. 소규모주택정비사업의 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제1항. 소규모주택정비사업의 시행자 중 ‘2명 이상’. -/
abbrev bound17p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제17조제3항. 소규모주택정비사업의 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제3항제1호. 소규모주택정비사업의 시행자 중 ‘20명 미만’. -/
abbrev bound17p3i1 (people : Nat) : Prop :=
  people < 20

/-- 제18조제1항. 소규모주택정비사업의 공공시행자 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조제1항제2호. 소규모주택정비사업의 공공시행자 지정 중 ‘3년 이내’. -/
abbrev bound18p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조제1항제5호. 소규모주택정비사업의 공공시행자 지정 중 ‘2분의 1 이상’. -/
abbrev ratio18p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제18조제1항제6호. 소규모주택정비사업의 공공시행자 지정 중 ‘2분의 1 이상’. -/
abbrev ratio18p1i6 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제18조제1항제6호. 소규모주택정비사업의 공공시행자 지정 중 ‘3분의 2 이상’. -/
abbrev ratio18p1i6n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제18조제2항. 소규모주택정비사업의 공공시행자 지정 중 ‘14일 이상’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제19조제2항. 소규모주택정비사업의 지정개발자 지정 중 ‘14일 이상’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제20조제2항. 시공자의 선정 등 중 ‘2회 이상’. -/
abbrev bound20p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제20조제4항. 시공자의 선정 등 중 ‘2회 이상’. -/
abbrev bound20p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제20조제6항. 시공자의 선정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제3항. 정비사업전문관리업자의 등록 및 선정 등 중 ‘2회 이상’. -/
abbrev bound21p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제22조제1항제1호. 주민합의체의 구성 등 중 ‘2명 이상 5명 이하’. -/
abbrev bound22p1i1 (people : Nat) : Prop :=
  people ≥ 2 ∧ people ≤ 5

/-- 제22조제1항제2호. 주민합의체의 구성 등 중 ‘20명 미만’. -/
abbrev bound22p1i2 (people : Nat) : Prop :=
  people < 20

/-- 제22조제2항. 주민합의체의 구성 등 중 ‘10분의 8 이상’. -/
abbrev ratio22p2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 8 * base

/-- 제22조제2항. 주민합의체의 구성 등 중 ‘3분의 2 이상’. -/
abbrev ratio22p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제22조제4항. 주민합의체의 구성 등 중 ‘5명 이하’. -/
abbrev bound22p4 (people : Nat) : Prop :=
  people ≤ 5

/-- 제22조제4항. 주민합의체의 구성 등 중 ‘2분의 1 이상’. -/
abbrev ratio22p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제22조제5항. 주민합의체의 구성 등 중 ‘10분의 8 이상’. -/
abbrev ratio22p5 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 8 * base

/-- 제22조제5항. 주민합의체의 구성 등 중 ‘3분의 2 이상’. -/
abbrev ratio22p5n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제22조제6항. 주민합의체의 구성 등 중 각 호의 결합(모두). -/
abbrev allItems22p6 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제22조제8항. 주민합의체의 구성 등 중 각 호의 결합(모두). -/
abbrev allItems22p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제22조제10항. 주민합의체의 구성 등 중 ‘14일 이상’. -/
abbrev bound22p10 (days : Nat) : Prop :=
  days ≥ 14

/-- 제23조제1항. 조합설립인가 등 중 ‘5명 이하’. -/
abbrev bound23p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제23조제1항. 조합설립인가 등 중 ‘4분의 3 이상’. -/
abbrev ratio23p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제23조제1항. 조합설립인가 등 중 ‘3분의 2 이상’. -/
abbrev ratio23p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제23조제1항. 조합설립인가 등 중 ‘2분의 1 이상’. -/
abbrev ratio23p1n3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제23조제2항. 조합설립인가 등 중 ‘5명 이하’. -/
abbrev bound23p2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제23조제2항. 조합설립인가 등 중 ‘10분의 7 이상’. -/
abbrev ratio23p2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 7 * base

/-- 제23조제2항. 조합설립인가 등 중 ‘10분의 7 이상’. -/
abbrev ratio23p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 7 * base

/-- 제23조제3항. 조합설립인가 등 중 ‘4분의 3 이상’. -/
abbrev ratio23p3 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제23조제3항. 조합설립인가 등 중 ‘3분의 2 이상’. -/
abbrev ratio23p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제23조제4항. 조합설립인가 등 중 ‘4분의 3 이상’. -/
abbrev ratio23p4 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제23조제4항. 조합설립인가 등 중 ‘3분의 2 이상’. -/
abbrev ratio23p4n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제23조제5항. 조합설립인가 등 중 ‘3분의 2 이상’. -/
abbrev ratio23p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제23조제6항. 조합설립인가 등 중 각 호의 결합(모두). -/
abbrev allItems23p6 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제23조제9항. 조합설립인가 등 중 ‘14일 이상’. -/
abbrev bound23p9 (days : Nat) : Prop :=
  days ≥ 14

/-- 제23조의2제2항. 조합설립인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의2제2항제1호. 조합설립인가의 취소 등 중 ‘2년 이내’. -/
abbrev bound23s2p2i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조의2제2항제2호. 조합설립인가의 취소 등 중 ‘3년 이내’. -/
abbrev bound23s2p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조의3제2항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 조합원의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항제2호. 조합원의 자격 등 중 ‘19세 미만’. -/
abbrev bound24p1i2 (age : Nat) : Prop :=
  age < 19

/-- 제24조제1항제2호. 조합원의 자격 등 중 ‘19세 이상’. -/
abbrev bound24p1i2n2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제24조제2항제1호. 조합원의 자격 등 중 ‘1년 이상’. -/
abbrev bound24p2i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제24조제2항제3호. 조합원의 자격 등 중 ‘2년 이상’. -/
abbrev bound24p2i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제25조제1항. 토지등소유자의 동의방법 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제2항. 건축심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제2항제2호. 건축심의 중 ‘3분의 2 이상’. -/
abbrev ratio26p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제26조제2항제3호. 건축심의 중 ‘2분의 1 이상’. -/
abbrev ratio26p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제27조제3항. 통합심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제28조제1항. 분양공고 및 분양신청 중 ‘90일 이내’. -/
abbrev bound28p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제28조제2항. 분양공고 및 분양신청 중 ‘30일 이상 60일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≥ 30 ∧ days ≤ 60

/-- 제28조의2제1항. 소규모재개발사업의 분양받을 권리의 산정 기준일 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제2항. 사업시행계획인가 중 ‘60일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제29조제6항. 사업시행계획인가 중 ‘14일 이상’. -/
abbrev bound29p6 (days : Nat) : Prop :=
  days ≥ 14

/-- 제32조제2항. 주택의 규모 및 건설비율 등 중 ‘100분의 90 이하’. -/
abbrev ratio32p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 90 * base

/-- 제33조제3항제6호. 관리처분계획의 내용 및 수립기준 중 ‘2명 이상’. -/
abbrev bound33p3i6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제35조제1항. 매도청구 중 ‘30일 이내’. -/
abbrev bound35p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제35조제3항. 매도청구 중 ‘60일 이내’. -/
abbrev bound35p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제35조제5항. 매도청구 중 ‘60일 이내’. -/
abbrev bound35p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제36조제1항. 분양신청을 하지 아니한 자 등에 대한 조치 중 ‘90일 이내’. -/
abbrev bound36p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제36조제2항. 분양신청을 하지 아니한 자 등에 대한 조치 중 ‘60일 이내’. -/
abbrev bound36p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제37조제3항. 건축물 등의 사용ㆍ수익의 중지 및 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제4항. 건축물 등의 사용ㆍ수익의 중지 및 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의2제1항. 소유자의 확인이 곤란한 건축물 등에 대한 처분 중 ‘2회 이상’. -/
abbrev bound38s2p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제38조의2제1항. 소유자의 확인이 곤란한 건축물 등에 대한 처분 중 ‘30일 이상’. -/
abbrev bound38s2p1n2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제43조의2제1항. 소규모주택정비 관리계획의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조의2제2항. 소규모주택정비 관리계획의 수립 중 ‘14일 이상’. -/
abbrev bound43s2p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제43조의3. 소규모주택정비 관리계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems43s3 (item1 item2 item3 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제43조의5제1항. 관리지역에서의 임대주택의 공급 및 인수 중 ‘100분의 50 이하’. -/
abbrev ratio43s5p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제43조의5제2항. 관리지역에서의 임대주택의 공급 및 인수 중 ‘100분의 15 이상’. -/
abbrev ratio43s5p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 15 * base

/-- 제43조의5제2항. 관리지역에서의 임대주택의 공급 및 인수 중 ‘100분의 30 이하’. -/
abbrev ratio43s5p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제43조의5제3항. 관리지역에서의 임대주택의 공급 및 인수 중 ‘100분의 50 이상’. -/
abbrev ratio43s5p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제43조의6제1항. 소규모주택정비 관리지역의 해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조의6제1항제2호. 소규모주택정비 관리지역의 해제 등 중 ‘3년 이내’. -/
abbrev bound43s6p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제43조의6제3항. 소규모주택정비 관리지역의 해제 등 중 ‘14일 이상’. -/
abbrev bound43s6p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제44조제3항. 보조 및 융자 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제48조제1항. 건축규제의 완화 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제48조제2항. 건축규제의 완화 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제5항. 건축규제의 완화 등에 관한 특례 중 ‘100분의 20 미만’. -/
abbrev ratio48p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 20 * base

/-- 제49조제1항제1호. 임대주택 건설에 따른 특례 중 ‘100분의 20 이상’. -/
abbrev ratio49p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제49조제1항제2호. 임대주택 건설에 따른 특례 중 ‘100분의 10 이상’. -/
abbrev ratio49p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제49조제1항제2호. 임대주택 건설에 따른 특례 중 ‘100분의 20 미만’. -/
abbrev ratio49p1i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 20 * base

/-- 제49조제2항. 임대주택 건설에 따른 특례 중 ‘100분의 10 이상’. -/
abbrev ratio49p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제49조제3항. 임대주택 건설에 따른 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조의2제2항. 자율주택정비사업, 소규모재개발사업 및 소규모재건축사업의 용적률 등에 관한 특례 중 ‘100분의 50 이하’. -/
abbrev ratio49s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제49조의2제3항. 자율주택정비사업, 소규모재개발사업 및 소규모재건축사업의 용적률 등에 관한 특례 중 ‘100분의 20 이상’. -/
abbrev ratio49s2p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제49조의2제3항. 자율주택정비사업, 소규모재개발사업 및 소규모재건축사업의 용적률 등에 관한 특례 중 ‘100분의 50 이하’. -/
abbrev ratio49s2p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제49조의2제5항. 자율주택정비사업, 소규모재개발사업 및 소규모재건축사업의 용적률 등에 관한 특례 중 ‘100분의 20 이상’. -/
abbrev ratio49s2p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제49조의2제5항. 자율주택정비사업, 소규모재개발사업 및 소규모재건축사업의 용적률 등에 관한 특례 중 ‘100분의 50 이하’. -/
abbrev ratio49s2p5n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제49조의2제7항. 자율주택정비사업, 소규모재개발사업 및 소규모재건축사업의 용적률 등에 관한 특례 중 ‘100분의 50 이상’. -/
abbrev ratio49s2p7 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제49조의3제1항. 정비기반시설 등 제공에 따른 용적률 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 빈집정비사업의 지침고시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조제3항. 빈집정비사업의 지침고시 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation52p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제53조제2항. 기술지원 및 정보제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제5항. 감독 등 중 ‘15일 이내’. -/
abbrev bound54p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제54조제5항. 감독 등 중 ‘15일 이내’. -/
abbrev bound54p5n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제55조제5항. 다른 법률의 인ㆍ허가등의 의제 등 중 ‘20일 이내’. -/
abbrev bound55p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제55조제5항. 다른 법률의 인ㆍ허가등의 의제 등 중 ‘20일 이내’. -/
abbrev bound55p5n2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제59조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조. 벌칙 중 ‘5년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 5

/-- 제59조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제60조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60 (item1 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제60조. 벌칙 중 ‘3년 이하’. -/
abbrev bound60 (years : Nat) : Prop :=
  years ≤ 3

/-- 제60조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount60 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제61조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제61조. 벌칙 중 ‘2년 이하’. -/
abbrev bound61 (years : Nat) : Prop :=
  years ≤ 2

/-- 제61조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount61 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제62조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제62조. 벌칙 중 ‘1년 이하’. -/
abbrev bound62 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제63조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare63 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제64조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount64p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제65조제4항. 이행강제금 중 ‘2회 이내’. -/
abbrev bound65p4 (times : Nat) : Prop :=
  times ≤ 2

end KoreanLaw.VacantHomes
