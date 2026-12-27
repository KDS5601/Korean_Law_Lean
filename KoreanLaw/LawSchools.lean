import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 법학전문대학원 설치ㆍ운영에 관한 법률 -/

namespace KoreanLaw.LawSchools

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제10조. 설치 선언. -/
def «설치».«법학교육위원회» : Institution .lawSchools :=
  ⟨"법학교육위원회", "제10조", .required, "법학전문대학원에 관한 다음 각 호의 사항을 심의하기 위하여 교육부장관 소속으로 법학교육위원회를 둔다.\n1. 법학전문대학원의 설치인가에 관한 사항(국립대학에 두는 법학전문대학원의 설치에 관한 사항을 포함한다)\n2. 법학전문대학원의 폐지 및 변경인가에 관한 사항(국립대학에 두는 법학전문대학원의 폐지 및 변경에 관한 사항을 포함한다)\n3. 개별 법학전문대학원의 정원에 관한 사항\n4. 법학전문대학원 설치인가의 세부기준에 관한 사항\n5. 그 밖에 법조인의 양성 및 법학전문대학원의 법학교육에 관하여 교육부장관이 회의에 부치는 사항"⟩

/-- 제28조. 설치 선언. -/
def «설치».«법학전문대학원평가위원회» : Institution .lawSchools :=
  ⟨"법학전문대학원평가위원회", "제28조", .required, "법학전문대학원의 교육평가에 관한 다음 각 호의 업무를 수행하기 위하여 「변호사법」 제78조에 따른 대한변호사협회 소속으로 법학전문대학원평가위원회를 둔다.\n1. 법학전문대학원의 교육ㆍ조직ㆍ운영 및 시설 등(이하 \"교육등\"이라 한다)에 대한 평가\n2. 적정한 평가를 위한 평가기법의 개발 및 평가기준의 수립"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제26조제2항. 입학자 중 비법학 학사학위자 3분의 1 이상. -/
abbrev nonLawDegrees (admitted qualified : Nat) : Prop :=
  0 < admitted ∧ qualified ≤ admitted ∧ admitted ≤ 3 * qualified

/-- 제26조제3항. 다른 대학 학사학위자 기준도 독립적으로 충족. 두 집단은 겹칠 수 있다. -/
abbrev admissions (admitted nonLaw otherUniversity : Nat) : Prop :=
  nonLawDegrees admitted nonLaw ∧ otherUniversity ≤ admitted ∧ admitted ≤ 3 * otherUniversity

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조. 법학교육위원회 위원의 제척사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제3항. 교원 등 중 ‘20인 미만’. -/
abbrev bound16p3 (people : Nat) : Prop :=
  people < 20

/-- 제16조제4항. 교원 등 중 ‘5년 이상’. -/
abbrev bound16p4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제16조제4항. 교원 등 중 ‘5분의 1 이상’. -/
abbrev ratio16p4 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제18조제2항. 학위과정 및 수업연한 중 ‘3년 이상’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제24조제2항. 적성시험의 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제2항. 학생구성의 다양성 중 ‘3분의 1 이상’. -/
abbrev ratio26p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제26조제3항. 학생구성의 다양성 중 ‘3분의 1 이상’. -/
abbrev ratio26p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제31조. 평가위원회 위원의 제척사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제2항. 평가위원회에 대한 자료제출의 요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제3항. 평가위원회에 대한 자료제출의 요구 등 중 ‘3개월 이내’. -/
abbrev bound37p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제37조제4항. 평가위원회에 대한 자료제출의 요구 등 중 ‘3개월 이상’. -/
abbrev bound37p4 (months : Nat) : Prop :=
  months ≥ 3

/-- 제40조. 인가취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제2호. 인가취소 중 ‘3회 이상’. -/
abbrev bound40i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제40조제3호. 인가취소 중 ‘3개월 이상’. -/
abbrev bound40i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제42조제3항. 인가취소 후 학생보호 중 ‘3개월 이내’. -/
abbrev bound42p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조. 벌칙 중 ‘3년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제46조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조. 벌칙 중 ‘1년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 1

/-- 제46조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.LawSchools
