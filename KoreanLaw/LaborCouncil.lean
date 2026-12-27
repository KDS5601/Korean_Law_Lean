import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경제사회노동위원회법 -/

namespace KoreanLaw.LaborCouncil

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1항. 설치 선언. -/
def «설치».«경제사회노동위원회» : Institution .laborCouncil :=
  ⟨"경제사회노동위원회", "제3조제1항", .required, "경제사회노동위원회(이하 “위원회”라 한다)는 대통령 소속으로 둔다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .laborCouncil :=
  ⟨"운영위원회", "제8조제1항", .required, "위원회는 다음 각 호의 사항을 처리하기 위하여 운영위원회를 둔다.\n1. 위원회 회의에 상정할 의안의 검토ㆍ조정\n2. 위원회로부터 위임받은 사항의 처리\n3. 그 밖에 위원회 활동의 지원"⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«의제별ㆍ업종별위원회» : Institution .laborCouncil :=
  ⟨"의제별ㆍ업종별위원회", "제9조제1항", .qualified, "위원회는 의제별ㆍ업종별위원회를 운영위원회에 둔다. 다만, 의제별ㆍ업종별위원회 각각의 존속기간은 최대 1년으로 하되, 필요한 경우 위원회의 의결로 연장할 수 있다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«의제개발ㆍ조정위원회» : Institution .laborCouncil :=
  ⟨"의제개발ㆍ조정위원회", "제10조제1항", .required, "위원회는 의제개발ㆍ조정위원회를 운영위원회에 둔다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«특별위원회» : Institution .laborCouncil :=
  ⟨"특별위원회", "제11조제1항", .optional, "위원회는 긴급한 현안에 대응하거나 다른 법률에서 심의하도록 규정된 업무를 수행하기 위하여 운영위원회에 특별위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 위원회의 회의 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항제2호. 위원회의 회의 중 ‘3분의 1 이상’. -/
abbrev ratio7p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제7조제3항. 위원회의 회의 중 ‘3분의 2 이상’. -/
abbrev ratio7p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제7조제3항. 위원회의 회의 중 ‘3분의 2 이상’. -/
abbrev ratio7p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제7조제4항. 위원회의 회의 중 ‘2분의 1 이상’. -/
abbrev ratio7p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제8조제2항. 운영위원회 중 ‘10명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 10

end KoreanLaw.LaborCouncil
