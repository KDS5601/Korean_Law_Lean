import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공군항공과학고등학교 설치법 -/

namespace KoreanLaw.AirForceSchool

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제12조제1항. 설치 선언. -/
def «설치».«학교운영위원회» : Institution .airForceSchool :=
  ⟨"학교운영위원회", "제12조제1항", .required, "다음 각 호의 학교운영 사항에 관하여 교장의 자문에 응하기 위하여 학교에 학교운영위원회를 둔다.\n1. 교육계획 심의에 관한 사항\n2. 신입생 선발 및 퇴교 심의에 관한 사항\n3. 그 밖에 학교운영의 중요한 정책에 관한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 학교 수업연한. -/
abbrev study (years : Nat) : Prop :=
  years = 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 입학자격 중 ‘15세 이상 17세 미만’. -/
abbrev bound4 (age : Nat) : Prop :=
  age ≥ 15 ∧ age < 17

end KoreanLaw.AirForceSchool
