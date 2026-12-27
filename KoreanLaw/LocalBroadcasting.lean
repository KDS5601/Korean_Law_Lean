import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역방송발전지원 특별법 -/

namespace KoreanLaw.LocalBroadcasting

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«지역방송» : LegalTerm .localBroadcasting :=
  ⟨"지역방송", "제2조제1항제1호", "“지역방송”이란 특별시 외의 지역을 방송구역으로 하거나 특별시 일부와 특별시 외의 지역을 방송구역으로 하는 지상파방송을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«지역방송사업자» : LegalTerm .localBroadcasting :=
  ⟨"지역방송사업자", "제2조제1항제2호", "“지역방송사업자”란 지역방송을 행하는 지상파방송사업자를 말한다."⟩

/-- 제9조. 설치 선언. -/
def «설치».«지역방송발전위원회» : Institution .localBroadcasting :=
  ⟨"지역방송발전위원회", "제9조", .required, "지역방송의 발전 및 지역방송콘텐츠의 경쟁력 강화와 유통구조 개선 등을 지원하기 위하여 방송미디어통신위원회 소속으로 지역방송발전위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제11조제2항. 설치 선언. -/
def «설치».«소위원회» : Institution .localBroadcasting :=
  ⟨"소위원회", "제11조제2항", .optional, "위원회는 필요한 경우 분야별 업무를 처리하기 위하여 소위원회를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제1항. 재적위원 과반수의 요구가 있으면 위원장이 지체 없이 회의를 소집한다. -/
abbrev meeting (total requesting : Nat) (immediate : Prop) : Prop :=
  majority requesting total → immediate

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 지역방송발전지원계획의 수립 중 ‘3년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 3

/-- 제7조제2항. 지역방송발전지원계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제6항. 지역방송발전지원계획의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 위원회의 구성 중 ‘9명 이내’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제10조제5항. 위원회의 구성 중 ‘30일 이내’. -/
abbrev bound10p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 회의 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes14p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제15조제2항. 자료제출 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.LocalBroadcasting
