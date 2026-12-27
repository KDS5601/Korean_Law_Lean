import KoreanLaw.Core

/-! 도로명주소법 -/

namespace KoreanLaw.RoadAddresses

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 주소정보 활용 기본계획 등의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 주소정보 활용 기본계획 등의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제2항. 도로명 등의 변경 및 폐지 중 ‘5분의 1 이상’. -/
abbrev ratio8p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제8조제4항제2호. 도로명 등의 변경 및 폐지 중 ‘5분의 4 이상’. -/
abbrev ratio8p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제9조제2항. 도로명판과 기초번호판의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 건물번호의 변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 상세주소의 부여 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조. 사업시행자 등의 도로명 부여 등 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제6항. 도로명주소의 사용 등 중 ‘30일 이내’. -/
abbrev bound19p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제1항. 사물주소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제6항. 주소정보기본도 등의 작성 및 활용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 주소정보시설의 관리 중 ‘1회 이상’. -/
abbrev bound26p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제34조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제34조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제34조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제35조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.RoadAddresses
