import KoreanLaw.Core

/-! 건축물의 분양에 관한 법률 -/

namespace KoreanLaw.BuildingSales

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2호. ‘분양’의 정의 중 ‘2인 이상’. -/
abbrev bound2i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제3조제1항. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제2항. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조제1항제2호. 분양 시기 등 중 ‘3분의 2 이상’. -/
abbrev ratio4p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제6조의3제2항. 분양 건축물의 전매행위 제한 중 ‘2명 이상’. -/
abbrev bound6s3p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조의3제3항. 분양 건축물의 전매행위 제한 중 ‘2인 이상’. -/
abbrev bound6s3p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조의4. 분양 건축물의 계약 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 설계의 변경 중 ‘5분의 4 이상’. -/
abbrev ratio7p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제7조제1항. 설계의 변경 중 ‘3분의 2 이상’. -/
abbrev ratio7p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제2항. 시정명령 중 ‘10일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제9조의2제2항. 보고 및 감독 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제1항. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount10p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제10조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount10p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제11조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare11 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제12조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount12p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제12조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount12p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.BuildingSales
