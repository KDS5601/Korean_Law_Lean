import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 민주평화통일자문회의법 -/

namespace KoreanLaw.PeaceCouncil

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제18조제1항. 설치 선언. -/
def «설치».«상임위원회» : Institution .peaceCouncil :=
  ⟨"상임위원회", "제18조제1항", .required, "통일자문회의의 회의에서 위임한 사항과 의장이 명한 사항을 처리하기 위하여 상임위원회를 둔다."⟩

/-- 제18조제5항. 설치 선언. -/
def «설치».«분과위원회» : Institution .peaceCouncil :=
  ⟨"분과위원회", "제18조제5항", .optional, "상임위원회에는 대통령령으로 정하는 바에 따라 분과위원회를 둘 수 있다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .peaceCouncil :=
  ⟨"운영위원회", "제19조제1항", .required, "통일자문회의의 운영에 관한 사항을 심의하기 위하여 운영위원회를 둔다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«지역협의회» : Institution .peaceCouncil :=
  ⟨"지역협의회", "제29조제1항", .optional, "통일자문회의는 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도ㆍ이북5도 및 재외동포별로 그 지역 출신의 위원으로 구성된 지역회의를 둘 수 있고, 시ㆍ군ㆍ구 및 해외 지역별로 지역협의회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조. 의사의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 의장ㆍ부의장 중 ‘25명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제6조제2항. 의장ㆍ부의장 중 ‘4분의 1 이상’. -/
abbrev ratio6p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제10조. 위원의 위촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조의2. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조의2제6호. 위원의 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount10s2i6 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제16조제1항. 퇴직 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제16조제2항. 퇴직 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 상임위원회 중 ‘300명 이상 500명 이하’. -/
abbrev bound18p2 (people : Nat) : Prop :=
  people ≥ 300 ∧ people ≤ 500

/-- 제19조제2항. 운영위원회 중 ‘50명 이내’. -/
abbrev bound19p2 (people : Nat) : Prop :=
  people ≤ 50

/-- 제20조제1항. 집회 중 ‘3분의 1 이상’. -/
abbrev ratio20p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제22조. 의사 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes22 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제31조제3항. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation31p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.PeaceCouncil
