import KoreanLaw.Core

/-! 간호법 -/

namespace KoreanLaw.Nursing

/-- 제4조제3항. 인증받은 간호학 과정 졸업예정자의 자격 간주. 실제 면허 취득에는 예정 시기의 졸업ㆍ학위 취득 필요. -/
abbrev prospectiveGraduate (accreditedProgram degreeExpected : Prop) (monthsToGraduation : Nat) :
    Prop :=
  accreditedProgram ∧ degreeExpected ∧ monthsToGraduation ≤ 6

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 간호사 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제3항. 간호사 면허 중 ‘6개월 이내’. -/
abbrev bound4p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조제2항. 전문간호사 자격인정 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항. 간호조무사 자격인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조제1항제1호. 간호조무사 자격인정 등 중 ‘6개월 이내’. -/
abbrev bound6p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제6조제1항제2호. 간호조무사 자격인정 등 중 ‘6개월 이내’. -/
abbrev bound6p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제6조제1항제3호. 간호조무사 자격인정 등 중 ‘6개월 이내’. -/
abbrev bound6p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제1항. 국가시험 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 면허 또는 자격의 등록과 조건 중 ‘3년 이내’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제1항. 진료지원업무의 수행 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 실태 및 취업상황 등의 신고 중 ‘3년마다’. -/
abbrev cycle17p1 (years : Nat) : Prop :=
  years = 3

/-- 제17조제4항. 실태 및 취업상황 등의 신고 중 ‘3년마다’. -/
abbrev cycle17p4 (years : Nat) : Prop :=
  years = 3

/-- 제34조제1항. 간호종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle34p1 (years : Nat) : Prop :=
  years = 5

/-- 제35조제1항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual35p1 (years : Nat) : Prop :=
  years = 1

/-- 제35조제2항. 연도별 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual35p2 (years : Nat) : Prop :=
  years = 1

/-- 제36조제2항. 계획수립의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제37조제1항. 실태조사 중 ‘5년마다’. -/
abbrev cycle37p1 (years : Nat) : Prop :=
  years = 5

/-- 제37조제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation37p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조제1항. 면허 또는 자격의 취소와 재교부 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제39조제1항제2호. 면허 또는 자격의 취소와 재교부 중 ‘3회 이상’. -/
abbrev bound39p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제39조제2항. 면허 또는 자격의 취소와 재교부 중 ‘1년 이내’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제2항. 면허 또는 자격의 취소와 재교부 중 ‘2년 이내’. -/
abbrev bound39p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조제2항. 면허 또는 자격의 취소와 재교부 중 ‘3년 이내’. -/
abbrev bound39p2n3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조제2항. 면허 또는 자격의 취소와 재교부 중 ‘10년 이내’. -/
abbrev bound39p2n4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제46조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound46p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제46조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제46조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제47조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare47 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.Nursing
