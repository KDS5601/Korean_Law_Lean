import KoreanLaw.Core

/-! 교육관련기관의 정보공개에 관한 특례법 -/

namespace KoreanLaw.EducationDisclosure

/-- 제3조제2항. 공시ㆍ제공 정보에 학생과 교원의 개인정보 포함 금지. -/
abbrev privacy (studentData teacherData : Prop) : Prop :=
  ¬studentData ∧ ¬teacherData

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 초ㆍ중등학교의 공시대상정보 등 중 ‘1회 이상’. -/
abbrev bound5p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제5조제1항. 초ㆍ중등학교의 공시대상정보 등 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조의2제1항. 유치원의 공시대상정보 등 중 ‘1회 이상’. -/
abbrev bound5s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제5조의2제1항. 유치원의 공시대상정보 등 중 ‘매년’의 주기. -/
abbrev annual5s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 고등교육기관의 공시대상정보 등 중 ‘1회 이상’. -/
abbrev bound6p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제6조제1항. 고등교육기관의 공시대상정보 등 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조의2제6항. 공개ㆍ공시 정보의 활용에 대한 시정 또는 변경 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조. 벌칙 중 ‘1년 이하’. -/
abbrev bound11 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount11 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.EducationDisclosure
