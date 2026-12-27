import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도시숲 등의 조성 및 관리에 관한 법률 -/

namespace KoreanLaw.UrbanForests

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도시숲» : LegalTerm .urbanForests :=
  ⟨"도시숲", "제2조제1호", "“도시숲”이란 도시에서 국민의 보건ㆍ휴양 증진 및 정서 함양과 체험활동 등을 위하여 조성ㆍ관리하는 산림 및 수목을 말하며, 「자연공원법」 제2조에 따른 공원구역은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«생활숲» : LegalTerm .urbanForests :=
  ⟨"생활숲", "제2조제2호", "“생활숲”이란 마을숲 등 생활권 및 학교와 그 주변지역에서 국민들에게 쾌적한 생활환경과 아름다운 경관의 제공 및 자연학습교육 등을 위하여 조성ㆍ관리하는 다음 각 목의 산림 및 수목을 말한다.\n가. 마을숲: 산림문화의 보전과 지역주민의 생활환경 개선 등을 위하여 마을 주변에 조성ㆍ관리하는 산림 및 수목\n나. 경관숲: 우수한 산림의 경관 자원(「산림자원의 조성 및 관리에 관한 법률」 제2조제2호다목에 따른 경관 자원을 말한다. 이하 같다) 보존과 자연학습교육 등을 위하여 조성ㆍ관리하는 산림 및 수목\n다. 학교숲: 「초ㆍ중등교육법」 제2조에 따른 학교와 그 주변지역에서 학습환경 개선과 자연학습교육 등을 위하여 조성ㆍ관리하는 산림 및 수목"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가로수» : LegalTerm .urbanForests :=
  ⟨"가로수", "제2조제3호", "“가로수”란 「도로법」 제10조에 따른 도로(고속국도를 제외한다) 등 대통령령으로 정하는 도로의 도로구역 안 또는 그 주변지역에 조성ㆍ관리하는 수목을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«도시숲등의 조성ㆍ관리 심의위원회» : Institution .urbanForests :=
  ⟨"도시숲등의 조성ㆍ관리 심의위원회", "제13조제1항", .qualified, "도시숲등의 조성ㆍ관리 등에 관한 다음 각 호의 사항을 심의하기 위하여 지방자치단체에 도시숲등의 조성ㆍ관리 심의위원회(이하 이 조에서 “위원회”라 한다)를 둔다. 다만, 지방자치단체 중 도, 구 및 광역시의 군의 경우에는 위원회를 두지 아니할 수 있다.\n1. 제6조에 따른 도시숲등 조성ㆍ관리계획의 수립 및 변경에 관한 사항\n2. 제6조의2제1항에 따른 연차별 가로수계획의 수립에 관한 사항\n3. 제12조제2항에 따른 진단조사 실시에 관한 사항\n4. 제12조제3항제1호부터 제4호까지의 규정에 따른 승인에 관한 사항 중 조례로 정하는 사항\n5. 그 밖에 도시숲등의 조성ㆍ관리에 관하여 필요하다고 인정하여 조례로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 지자체장별 조성·관리계획 수립 및 시행 주기와 예외. -/
abbrev managementPlan (province district metropolitanCounty prepared implemented : Prop) (years :
    Nat) : Prop :=
  ¬(province ∨ district ∨ metropolitanCounty) → prepared ∧ implemented ∧ years = 10

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 도시숲등 기본계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 10

/-- 제5조제2항. 도시숲등 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제7항. 도시숲등 기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 도시숲등 조성ㆍ관리계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 10

/-- 제6조의2제1항. 가로수 조성ㆍ관리계획 수립 등 중 ‘매년’의 주기. -/
abbrev annual6s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 실태조사 및 통계관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제3항. 가로수의 조성ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제2항. 도시숲등의 조성ㆍ관리 심의위원회 중 ‘7명 이상 15명 이하’. -/
abbrev bound13p2 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제13조제3항. 도시숲등의 조성ㆍ관리 심의위원회 중 ‘2명 이상’. -/
abbrev bound13p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제15조. 도시숲등의 조성ㆍ관리 사업의 시공 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항. 도시숲지원센터의 지정ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항제3호. 도시숲지원센터의 지정ㆍ운영 등 중 ‘1년 이내’. -/
abbrev bound16p3i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제3항제3호. 도시숲지원센터의 지정ㆍ운영 등 중 ‘1년 이상’. -/
abbrev bound16p3i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조제4항. 도시숲지원센터의 지정ㆍ운영 등 중 ‘1년 이내’. -/
abbrev bound16p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제4항. 도시숲지원센터의 지정ㆍ운영 등 중 ‘3년 이내’. -/
abbrev bound16p4n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제1항. 원상회복명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 보고 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제26조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제26조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.UrbanForests
