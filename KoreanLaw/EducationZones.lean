import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교육국제화특구의 지정ㆍ운영 및 육성에 관한 특별법 -/

namespace KoreanLaw.EducationZones

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«교육국제화특구» : LegalTerm .educationZones :=
  ⟨"교육국제화특구", "제2조", "이 법에서 \"교육국제화특구\"란 외국어 교육 및 국제화 교육의 활성화를 위하여 조성된 지역으로서 제4조에 따라 지정된 지역을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«교육국제화특구위원회» : Institution .educationZones :=
  ⟨"교육국제화특구위원회", "제7조제1항", .required, "특구의 육성에 관한 다음 각 호의 사항을 심의하기 위하여 교육부에 교육국제화특구위원회(이하 \"교육국제화특구위원회\"라 한다)를 둔다.\n1. 특구에 관한 기본정책과 제도\n2. 특구의 지정, 지정해제 및 변경\n3. 특구육성종합계획의 수립 및 변경\n4. 특구육성종합계획에 따른 해당 부처의 지원계획\n5. 특구와 관련하여 관계 중앙행정기관의 장 및 특구 시ㆍ도지사의 의견조정\n6. 제17조에 따른 옴부즈만의 위촉\n7. 그 밖에 특구의 지정ㆍ운영 및 육성에 관하여 대통령령으로 정하는 사항"⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«실시계획심의위원회» : Institution .educationZones :=
  ⟨"실시계획심의위원회", "제9조제1항", .required, "연차별 실시계획에 관한 다음 각 호의 사항을 심의하기 위하여 특구 시ㆍ도지사 소속으로 실시계획심의위원회를 둔다.\n1. 연차별 실시계획의 세부 내용\n2. 특구육성종합계획 및 연차별 실시계획에 대한 주민 의견 청취와 주민 참여\n3. 그 밖에 특구 조성사업에 필요한 사항으로서 조례로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 특구육성종합계획의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 특구의 지정 등 중 ‘14일 이상’. -/
abbrev bound4p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제6조제1항. 특구육성종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 특구육성종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제6항. 특구육성종합계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 교육국제화특구위원회 중 ‘20명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제7조제2항. 교육국제화특구위원회 중 ‘7명 이상’. -/
abbrev bound7p2n2 (people : Nat) : Prop :=
  people ≥ 7

/-- 제8조제1항. 연차별 실시계획 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제5항. 연차별 실시계획 중 ‘매년’의 주기. -/
abbrev annual8p5 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 실시계획심의위원회 중 ‘15명 이내’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제9조제3항. 실시계획심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제3항제1호. 실시계획심의위원회 중 ‘5년 이상’. -/
abbrev bound9p3i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제9조제3항제2호. 실시계획심의위원회 중 ‘5년 이상’. -/
abbrev bound9p3i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제20조. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual20 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.EducationZones
