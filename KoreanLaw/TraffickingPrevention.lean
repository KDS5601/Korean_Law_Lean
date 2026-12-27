import KoreanLaw.Core

/-! 인신매매등방지 및 피해자보호 등에 관한 법률 -/

namespace KoreanLaw.TraffickingPrevention

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용 대상 인신매매등피해자 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 인신매매등 방지 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 인신매매등 방지 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제8조제3항. 인신매매등 방지 종합계획의 수립 중 ‘매년’의 주기. -/
abbrev annual8p3 (years : Nat) : Prop :=
  years = 1

/-- 제8조제5항. 인신매매등 방지 종합계획의 수립 중 ‘매년’의 주기. -/
abbrev annual8p5 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 인신매매등방지정책조정협의회 중 ‘15인 이내’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제10조제1항. 인신매매등 실태조사 중 ‘5년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제2항. 인신매매등 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 교육 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제21조제2항. 신고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제33조제4항제1호. 지원시설의 설치ㆍ운영 등 중 ‘1년 이내’. -/
abbrev bound33p4i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조제4항제2호. 지원시설의 설치ㆍ운영 등 중 ‘2년 이내’. -/
abbrev bound33p4i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조제4항제5호. 지원시설의 설치ㆍ운영 등 중 ‘2년 이내’. -/
abbrev bound33p4i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조제1항. 지원시설의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제1항. 지원시설 등의 평가 중 ‘3년마다’. -/
abbrev cycle38p1 (years : Nat) : Prop :=
  years = 3

/-- 제48조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound48p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount48p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제48조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound48p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제48조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제48조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound48p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare49 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제50조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제50조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.TraffickingPrevention
