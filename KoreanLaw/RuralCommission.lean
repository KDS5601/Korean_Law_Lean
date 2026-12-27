import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어업ㆍ농어촌특별위원회 설치 및 운영에 관한 법률 -/

namespace KoreanLaw.RuralCommission

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 설치 선언. -/
def «설치».«농어업ㆍ농어촌특별위원회» : Institution .ruralCommission :=
  ⟨"농어업ㆍ농어촌특별위원회", "제2조제1항", .required, "대통령 소속으로 농어업ㆍ농어촌특별위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .ruralCommission :=
  ⟨"분과위원회", "제8조제1항", .required, "위원회는 위원회의 효율적인 운영을 위하여 분야별로 분과위원회를 둔다. 이 경우 분과위원회의 위원장은 위촉위원 중에서 위원장이 지명하는 사람이 된다."⟩

/-- 제8조제2항. 설치 선언. -/
def «설치».«특별위원회» : Institution .ruralCommission :=
  ⟨"특별위원회", "제8조제2항", .optional, "위원회는 소관 업무 중 특정 현안을 논의하기 위하여 필요한 경우 존속기간을 정하여 운영하는 특별위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 농어업·농어촌특별위원회 위촉위원의 통상 임기와 연임 가능성, 보궐 위촉 시 전임자 잔여 임기. -/
abbrev appointedTerm (replacement renewable : Prop) (termMonths remainingMonths : Nat) : Prop :=
  ((¬replacement → termMonths = 24) ∧ renewable) ∧ (replacement → termMonths = remainingMonths)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2항제7호. 위원회의 설치 및 기능 중 ‘4분의 1 이상’. -/
abbrev ratio2p2i7 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제3조제1항. 위원회의 구성 중 ‘30명 이내’. -/
abbrev bound3p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제5조. 위원의 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제2항제2호. 회의 중 ‘3분의 1 이상’. -/
abbrev ratio7p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제7조제3항. 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes7p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

end KoreanLaw.RuralCommission
