import KoreanLaw.Core

/-! 국내입양에 관한 특별법 -/

namespace KoreanLaw.DomesticAdoption

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제1항. 국내입양 활성화 기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제2항. 국내입양 활성화 기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제11조제1항. 국내입양 활성화 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제3항. 입양정책위원회 중 ‘50명 이내’. -/
abbrev bound12p3 (people : Nat) : Prop :=
  people ≤ 50

/-- 제12조제3항. 입양정책위원회 중 ‘15명 이내’. -/
abbrev bound12p3n2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제12조제3항. 입양정책위원회 중 ‘3분의 2 이상’. -/
abbrev ratio12p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제15조제1항제1호. 입양의 의사표시 중 ‘13세 이상’. -/
abbrev bound15p1i1 (age : Nat) : Prop :=
  age ≥ 13

/-- 제15조제1항제2호. 입양의 의사표시 중 ‘13세 미만’. -/
abbrev bound15p1i2 (age : Nat) : Prop :=
  age < 13

/-- 제15조제2항. 입양의 의사표시 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 입양에 대한 친생부모의 동의 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항제1호. 입양에 대한 친생부모의 동의 중 ‘3년 이상’. -/
abbrev bound16p2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제18조제1항. 양부모가 될 자격 등 중 각 호의 결합(모두). -/
abbrev allItems18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제21조제2항. 가정법원의 입양허가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제3항. 가정법원의 입양허가 중 ‘6개월 이내’. -/
abbrev bound21p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항. 임시양육결정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 입양의 취소 중 ‘6개월 이내’. -/
abbrev bound28p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제1항. 관계 기관 등에 대한 협조 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound40p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount40p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제41조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare41 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제42조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.DomesticAdoption
