import KoreanLaw.Core

/-! 학교도서관진흥법 -/

namespace KoreanLaw.SchoolLibraries

/-- 제12조제2항. 학교도서관의 인력 배치. -/
abbrev staffing (teacherLibrarian practicalInstructor librarian : Prop) : Prop :=
  teacherLibrarian ∨ practicalInstructor ∨ librarian

/-- 제12조제3항. 사서교사 등의 정원ㆍ배치기준ㆍ업무범위를 정할 때 고려할 요소. -/
abbrev staffingCriteria (schoolSize qualifications : Prop) : Prop :=
  schoolSize ∧ qualifications

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 학교도서관진흥기본계획 중 ‘5년마다’. -/
abbrev cycle7p2 (years : Nat) : Prop :=
  years = 5

/-- 제8조제3항. 학교도서관진흥위원회 중 ‘9인 이상 11인 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 11

/-- 제16조제2항. 업무협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.SchoolLibraries
