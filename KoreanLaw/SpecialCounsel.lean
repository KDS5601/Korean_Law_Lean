import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 특별검사의 임명 등에 관한 법률 -/

namespace KoreanLaw.SpecialCounsel

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제4조제1항. 설치 선언. -/
def «설치».«특별검사후보추천위원회» : Institution .specialCounsel :=
  ⟨"특별검사후보추천위원회", "제4조제1항", .required, "특별검사 후보자의 추천을 위하여 국회에 특별검사후보추천위원회(이하 이 조에서 “추천위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제4항. 직무상 필요에 따른 파견 요청 시 검사와 그 밖의 공무원 각각의 상한. -/
abbrev secondment (needed : Prop) (prosecutors others : Nat) : Prop :=
  needed ∧ prosecutors ≤ 5 ∧ others ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 특별검사 임명절차 중 ‘15년 이상’. -/
abbrev bound3p2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제4조제4항. 특별검사후보추천위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조제5항. 특별검사후보추천위원회 중 ‘3분의 1 이상’. -/
abbrev ratio4p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제5조. 특별검사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제3호. 특별검사의 결격사유 중 ‘1년 이내’. -/
abbrev bound5i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제5조제4호. 특별검사의 결격사유 중 ‘1년 이내’. -/
abbrev bound5i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제4항. 특별검사의 직무범위와 권한 등 중 ‘5명 이내’. -/
abbrev bound7p4 (people : Nat) : Prop :=
  people ≤ 5

/-- 제7조제4항. 특별검사의 직무범위와 권한 등 중 ‘30명 이내’. -/
abbrev bound7p4n2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제7조제5항. 특별검사의 직무범위와 권한 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 특별검사보 및 특별수사관의 임명과 권한 중 ‘7년 이상’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제8조제1항. 특별검사보 및 특별수사관의 임명과 권한 중 ‘3일 이내’. -/
abbrev bound8p1n2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제8조제3항. 특별검사보 및 특별수사관의 임명과 권한 중 ‘30명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 30

/-- 제8조의3제1항. 특별검사 등의 구속기간 및 연장 중 ‘10일 이내’. -/
abbrev bound8s3p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제2항. 수사기간 등 중 ‘60일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제10조제5항. 수사기간 등 중 ‘3일 이내’. -/
abbrev bound10p5 (days : Nat) : Prop :=
  days ≤ 3

/-- 제11조제1항. 재판기간 등 중 ‘6개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항. 재판기간 등 중 ‘3개월 이내’. -/
abbrev bound11p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조. 사건의 처리보고 중 ‘10일 이내’. -/
abbrev bound12 (days : Nat) : Prop :=
  days ≤ 10

/-- 제13조제5항. 보수 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 해임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조. 회계보고 등 중 ‘10일 이내’. -/
abbrev bound17 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조. 회계보고 등 중 ‘10일 이내’. -/
abbrev bound17n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제20조제3항제2호. 이의신청 중 ‘24시간 이내’. -/
abbrev bound20p3i2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제20조제4항. 이의신청 중 ‘48시간 이내’. -/
abbrev bound20p4 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제22조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제22조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound22p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound22p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound22p3n2 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.SpecialCounsel
