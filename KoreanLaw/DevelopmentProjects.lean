import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부동산개발사업 관리 등에 관한 법률 -/

namespace KoreanLaw.DevelopmentProjects

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«부동산개발사업» : LegalTerm .developmentProjects :=
  ⟨"부동산개발사업", "제2조제1호", "“부동산개발사업”이란 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 「건축법」에 따른 건축물 중에서 대통령령으로 정하는 용도 및 규모로 건축허가(다른 법률에 따라 「건축법」의 건축허가가 의제 처리되는 경우를 포함한다)를 받아야 하는 사업\n나. 「공공주택 특별법」 제2조제3호가목에 따른 공공주택지구조성사업, 같은 호 나목에 따른 공공주택건설사업 및 같은 호 마목에 따른 도심 공공주택 복합사업\n다. 「도시개발법」에 따른 도시개발사업\n라. 「도시 및 주거환경정비법」에 따른 정비사업\n마. 「도심 복합개발 지원에 관한 법률」에 따른 복합개발사업\n바. 「산업입지 및 개발에 관한 법률」에 따른 산업단지개발사업\n사. 「주택법」 제15조에 따른 주택건설사업 및 대지조성사업\n아. 그 밖에 가목부터 사목까지의 사업과 유사한 사업으로서 대통령령으로 정하는 사업"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사업시행자» : LegalTerm .developmentProjects :=
  ⟨"사업시행자", "제2조제2호", "“사업시행자”란 부동산개발사업을 시행하거나 시행하려는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부동산개발사업 관리» : LegalTerm .developmentProjects :=
  ⟨"부동산개발사업 관리", "제2조제3호", "“부동산개발사업 관리”란 부동산개발사업의 전 과정에 걸쳐 관련 정보를 체계적으로 수집ㆍ분석하고 부동산개발사업의 원활한 추진을 지원하는 것을 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«부동산개발사업조정위원회» : Institution .developmentProjects :=
  ⟨"부동산개발사업조정위원회", "제12조제1항", .required, "제17조제1항에 따라 조정 신청을 받은 부동산개발사업에 대하여 다음 각 호의 사항을 심의ㆍ조정하기 위하여 국토교통부장관 소속으로 부동산개발사업조정위원회(이하 “조정위원회”라 한다)를 둔다.\n1. 부동산개발사업의 사업계획 등 사업의 내용에 관한 사항\n2. 제20조제1항에 따른 조정안의 사후관리를 위하여 필요한 사항\n3. 그 밖에 부동산개발사업의 원활한 진행을 위하여 대통령령으로 정하는 사항"⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«실무위원회» : Institution .developmentProjects :=
  ⟨"실무위원회", "제16조제1항", .optional, "조정위원회를 효율적으로 운영하기 위하여 조정위원회에 실무위원회를 둘 수 있다."⟩

/-- 제22조의2제1항. 설치 선언. -/
def «설치».«신속 인ㆍ허가 지원센터» : Institution .developmentProjects :=
  ⟨"신속 인ㆍ허가 지원센터", "제22조의2제1항", .optional, "국토교통부장관은 부동산개발사업의 신속한 인가ㆍ허가 등을 지원하기 위하여 국토교통부에 신속 인ㆍ허가 지원센터(이하 “지원센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조. 조정절차 공개에 필요한 조정위원회 위원 과반수의 찬성. -/
abbrev mayDisclose (members yes : Nat) : Prop :=
  yes ≤ members ∧ members < 2 * yes

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 부동산개발사업의 사업계획 등 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조제1항. 부동산개발사업의 사업계획 등 보고 중 ‘60일 이내’. -/
abbrev bound5p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제6조제1항. 부동산개발사업의 취소 등 보고 중 ‘60일 이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제7조제2항. 부동산개발사업의 추진현황 보고 등 중 ‘60일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제1항. 조정위원회의 구성 등 중 ‘20명 이내’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제13조제6항. 조정위원회의 구성 등 중 ‘6개월 이상’. -/
abbrev bound13p6 (months : Nat) : Prop :=
  months ≥ 6

/-- 제14조. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제2항. 조정위원회의 회의 중 ‘3분의 2 이상’. -/
abbrev ratio15p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제17조제1항. 조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 조정의 신청 등 중 ‘14일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제18조제1항. 신청의 각하 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제4항. 조정절차 등 중 ‘30일 이내’. -/
abbrev bound19p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제5항. 조정절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제3항. 조정안의 제시 등 중 ‘60일 이내’. -/
abbrev bound20p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제25조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제25조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DevelopmentProjects
