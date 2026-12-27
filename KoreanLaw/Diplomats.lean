import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 외무공무원법 -/

namespace KoreanLaw.Diplomats

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제7조제1항. 설치 선언. -/
def «설치».«외무인사위원회» : Institution .diplomats :=
  ⟨"외무인사위원회", "제7조제1항", .required, "외무공무원의 인사에 관한 중요사항을 심의하기 위하여 외교부에 외무인사위원회를 둔다."⟩

/-- 제13조의2제2항. 설치 선언. -/
def «설치».«자격심사위원회_제13조의2제2항» : Institution .diplomats :=
  ⟨"자격심사위원회", "제13조의2제2항", .required, "제1항에 따른 자격심사를 위하여 외교부에 7명 이상 15명 이하의 위원으로 구성된 외무공무원 자격심사위원회를 둔다."⟩

/-- 제24조제3항. 설치 선언. -/
def «설치».«적격심사위원회» : Institution .diplomats :=
  ⟨"적격심사위원회", "제24조제3항", .required, "외무공무원 적격심사를 위하여 외교부에 외무공무원 적격심사위원회를 둔다."⟩

/-- 제25조제2항. 설치 선언. -/
def «설치».«자격심사위원회_제25조제2항» : Institution .diplomats :=
  ⟨"자격심사위원회", "제25조제2항", .required, "공관장 자격심사를 위하여 외교부에 공관장 자격심사위원회를 둔다."⟩

/-- 제28조제3항. 설치 선언. -/
def «설치».«징계위원회» : Institution .diplomats :=
  ⟨"징계위원회", "제28조제3항", .required, "제2항에서 규정된 직위에 있지 아니한 외무공무원에 대한 징계의 의결을 위하여 외교부에 대통령령으로 정하는 바에 따라 외무공무원 징계위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제25조제3항. 공관장 자격심사위원회 규모. -/
abbrev panel (count : Nat) : Prop :=
  7 ≤ count ∧ count ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 외무인사위원회의 설치 중 ‘7명 이상’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≥ 7

/-- 제9조제2항. 임용자격 및 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제3항. 신규채용 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제3항제1호. 신규채용 중 ‘3년 이내’. -/
abbrev bound10p3i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제3항제2호. 신규채용 중 ‘3년 이상’. -/
abbrev bound10p3i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제13조의2제2항. 외무공무원 자격심사 중 ‘7명 이상 15명 이하’. -/
abbrev bound13s2p2 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제24조제1항. 외무공무원 적격심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항. 외무공무원 적격심사 중 ‘6개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제4항. 외무공무원 적격심사 중 ‘1명 이상’. -/
abbrev bound24p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제24조제4항. 외무공무원 적격심사 중 ‘7명 이상 15명 이하’. -/
abbrev bound24p4n2 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제25조제3항. 공관장 자격심사 중 ‘7명 이상 15명 이하’. -/
abbrev bound25p3 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제26조제1항. 당연 퇴직 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.Diplomats
