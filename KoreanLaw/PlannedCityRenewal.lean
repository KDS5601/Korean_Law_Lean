import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 노후계획도시 정비 및 지원에 관한 특별법 -/

namespace KoreanLaw.PlannedCityRenewal

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«노후계획도시» : LegalTerm .plannedCityRenewal :=
  ⟨"노후계획도시", "제2조제1호", "“노후계획도시”란 대규모 주택공급 등을 목적으로 「택지개발촉진법」에 따른 택지개발사업 등 대통령령으로 정하는 사업에 따라 조성 후 20년 이상 경과하고 면적이 대통령령으로 정하는 바에 따라 100만 제곱미터 이상인 지역으로 제6조에 따라 노후계획도시정비기본계획이 수립된 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«노후계획도시정비기본방침» : LegalTerm .plannedCityRenewal :=
  ⟨"노후계획도시정비기본방침", "제2조제2호", "“노후계획도시정비기본방침”이란 국토교통부장관이 노후계획도시의 도시기능 향상 및 정주여건 개선을 종합적ㆍ체계적ㆍ효율적으로 추진하기 위하여 수립하는 국가의 정책추진방향을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«노후계획도시정비기본계획» : LegalTerm .plannedCityRenewal :=
  ⟨"노후계획도시정비기본계획", "제2조제3호", "“노후계획도시정비기본계획”이란 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ특별자치도지사ㆍ시장 또는 군수(광역시의 관할 구역에 있는 군의 군수는 제외한다. 이하 같다)가 노후계획도시정비기본방침에 따라 관할 구역 내 노후계획도시의 기본적인 정비방향 등을 설정하기 위하여 수립하는 계획을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«노후계획도시특별정비예정구역» : LegalTerm .plannedCityRenewal :=
  ⟨"노후계획도시특별정비예정구역", "제2조제4호", "“노후계획도시특별정비예정구역”이란 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ특별자치도지사ㆍ시장 또는 군수가 노후계획도시정비기본계획에 따라 노후계획도시정비사업을 추진하려는 구역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«노후계획도시특별정비구역» : LegalTerm .plannedCityRenewal :=
  ⟨"노후계획도시특별정비구역", "제2조제5호", "“노후계획도시특별정비구역”이란 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ특별자치도지사ㆍ시장 또는 군수가 노후계획도시정비사업을 하기 위하여 제13조에 따라 지정ㆍ고시하는 구역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«노후계획도시정비사업» : LegalTerm .plannedCityRenewal :=
  ⟨"노후계획도시정비사업", "제2조제6호", "“노후계획도시정비사업”이란 노후계획도시정비기본계획에 따라 시행하는 다음 각 목의 사업을 말한다.\n가. 「도시 및 주거환경정비법」에 따른 재개발사업 및 재건축사업\n나. 「주택법」에 따른 리모델링사업\n다. 「공공주택 특별법」에 따른 공공주택사업\n라. 「도시개발법」에 따른 도시개발사업\n마. 「국토의 계획 및 이용에 관한 법률」에 따른 도시ㆍ군계획시설사업\n바. 「대도시권 광역교통 관리에 관한 특별법」 제2조제2호 각 목의 광역교통시설(이하 “광역교통시설”이라 한다)을 확충하기 위한 사업\n사. 「국가통합교통체계효율화법」에 따른 복합환승센터 개발사업\n아. 「스마트도시 조성 및 산업진흥 등에 관한 법률」에 따른 스마트도시건설사업\n자. 「역세권의 개발 및 이용에 관한 법률」에 따른 역세권개발사업\n차. 그 밖에 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ특별자치도지사ㆍ시장 또는 군수가 노후계획도시정비기본계획의 시행에 필요하다고 인정하는 사업"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«토지등소유자» : LegalTerm .plannedCityRenewal :=
  ⟨"토지등소유자", "제2조제7호", "“토지등소유자”란 노후계획도시특별정비구역에 위치한 토지 또는 건축물의 소유자(「도시 및 주거환경정비법」에 따른 재건축사업의 경우에는 건축물 및 그 부속토지의 소유자를 말한다)와 그 지상권자를 말한다. 다만, 「자본시장과 금융투자업에 관한 법률」 제8조제7항에 따른 신탁업자(이하 “신탁업자”라 한다)가 사업시행자로 지정된 경우 노후계획도시특별정비구역 내 토지등소유자가 노후계획도시정비사업을 목적으로 신탁업자에게 신탁한 토지 또는 건축물에 대하여는 위탁자를 토지등소유자로 본다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«주택단지» : LegalTerm .plannedCityRenewal :=
  ⟨"주택단지", "제2조제8호", "“주택단지”란 주택 및 부대시설ㆍ복리시설을 건설하거나 대지로 조성되는 일단(一團)의 토지로서 다음 각 목의 어느 하나에 해당하는 일단의 토지를 말한다. 다만, 도로ㆍ철도 등의 시설로 분리되는 경우 또는 관계 법령에 따라 별개의 사용승인을 받거나 구분관리되는 경우 등 대통령령으로 정하는 경우에는 별개의 주택단지로 본다.\n가. 「주택법」 제15조에 따른 사업계획승인을 받아 주택 및 부대시설ㆍ복리시설을 건설한 일단의 토지\n나. 「건축법」 제11조에 따른 건축허가를 받아 아파트 또는 연립주택을 건설한 일단의 토지"⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«노후계획도시정비특별위원회» : Institution .plannedCityRenewal :=
  ⟨"노후계획도시정비특별위원회", "제8조제1항", .required, "노후계획도시정비에 관한 정책을 종합적이고 효율적으로 추진하기 위하여 국토교통부에 노후계획도시정비특별위원회(이하 “특별위원회”라 한다)를 둔다."⟩

/-- 제8조제5항. 설치 선언. -/
def «설치».«도시정비기획단» : Institution .plannedCityRenewal :=
  ⟨"도시정비기획단", "제8조제5항", .required, "특별위원회의 업무를 지원하고 다음 각 호의 업무를 수행하기 위하여 국토교통부장관 소속으로 도시정비기획단을 둔다.\n1. 기본방침의 작성\n2. 기본계획의 수립, 노후계획도시정비사업의 시행, 노후계획도시특별정비구역의 지정 등에 대한 지원\n3. 제10조제1항에 따른 지방노후계획도시정비위원회, 관계 행정기관 및 관계 기관과의 협의\n4. 노후계획도시정비사업 관련 예산에 관한 사항\n5. 그 밖에 특별위원회 지원을 위하여 필요한 사항으로서 대통령령으로 정하는 업무"⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«실무위원회» : Institution .plannedCityRenewal :=
  ⟨"실무위원회", "제9조제1항", .optional, "특별위원회는 효율적인 운영을 위하여 특별위원회로부터 위임받은 사항을 심의하는 실무위원회를 둘 수 있다. 이 경우 실무위원회의 심의를 거친 사항은 특별위원회의 심의를 거친 것으로 본다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«지방노후계획도시정비위원회» : Institution .plannedCityRenewal :=
  ⟨"지방노후계획도시정비위원회", "제10조제1항", .optional, "다음 각 호의 사항을 심의하거나 자문에 응하게 하기 위하여 지방자치단체에 지방노후계획도시정비위원회(이하 “지방위원회”라 한다)를 둘 수 있다.\n1. 기본계획의 수립 및 변경\n2. 제13조에 따른 특별정비계획의 결정 및 특별정비구역의 지정\n3. 제17조에 따른 특별정비구역 지정의 해제\n4. 제18조에 따른 노후계획도시정비선도지구의 지정 및 변경 지정\n5. 제27조에 따른 리모델링사업에 대한 특례 적용\n6. 그 밖에 노후계획도시정비와 관련하여 필요한 사항"⟩

/-- 제18조의3제3항. 설치 선언. -/
def «설치».«조합설립추진위원회» : Institution .plannedCityRenewal :=
  ⟨"조합설립추진위원회", "제18조의3제3항", .optional, "주민대표단이 제2항제1호에 따라 「도시 및 주거환경정비법」 제35조에 따른 조합 설립을 결정한 경우에는 같은 법 제31조제2항에도 불구하고 특별정비예정구역을 대상으로 조합설립추진위원회를 구성할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제6항. 이 법 시행일부터 특별위원회 존속기간. -/
abbrev duration (years : Nat) : Prop :=
  years = 5

/-- 제36조제2항. 관계 서류 등의 열람. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘노후계획도시’의 정의 중 ‘20년 이상’. -/
abbrev bound2i1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제4조제1항. 노후계획도시정비기본방침의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조. 기본방침의 내용 중 각 호의 결합(모두). -/
abbrev allItems5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제6조제1항. 노후계획도시정비기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 노후계획도시정비기본계획의 수립 등 중 ‘14일 이상’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제6조제2항. 노후계획도시정비기본계획의 수립 등 중 ‘60일 이내’. -/
abbrev bound6p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제7조제1항. 기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제8조제3항. 노후계획도시정비특별위원회의 설치 등 중 ‘10명 이상 30명 이하’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 30

/-- 제11조제1항. 노후계획도시특별정비구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제1항. 특별정비계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17 ∧ item18 ∧ item19

/-- 제12조제2항. 특별정비계획의 수립 중 ‘60일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조의2. 기본계획 수립과 특별정비구역 지정 등 절차의 병행 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 행위 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제16조제2항. 행위 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제7항. 행위 등의 제한 중 ‘3년 이내’. -/
abbrev bound16p7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조제1항. 특별정비구역 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 특별정비구역 지정의 해제 중 ‘60일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제18조의2제2항. 주민대표단의 구성ㆍ승인 등 중 ‘5명 이상 25명 이하’. -/
abbrev bound18s2p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 25

/-- 제19조제2항. 노후계획도시정비사업의 사업시행자 등 중 ‘2분의 1 이상’. -/
abbrev ratio19p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제24조제3항. 통합심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제26조의3제1항. 재개발 및 재건축 사업시행의 특례 중 ‘2분의 1 이상’. -/
abbrev ratio26s3p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제26조의3제4항. 재개발 및 재건축 사업시행의 특례 중 ‘2분의 1 이상’. -/
abbrev ratio26s3p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제27조. 리모델링사업에 대한 특례 중 ‘100분의 140 이하’. -/
abbrev ratio27 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 140 * base

/-- 제28조제1항. 「국유재산법」 등에 관한 특례 중 ‘50년 이내’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 50

/-- 제30조제2항. 공공기여 중 ‘100분의 70 이하’. -/
abbrev ratio30p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 70 * base

/-- 제30조제4항. 공공기여 중 ‘100분의 50 이상’. -/
abbrev ratio30p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제35조의2제2항. 노후계획도시정비플랫폼의 구축 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조제2항. 관계 서류 등의 열람 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조제1항. 주택 등 건축물을 분양받을 권리의 산정 기준일 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제40조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제40조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound40p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound40p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40p3 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.PlannedCityRenewal
