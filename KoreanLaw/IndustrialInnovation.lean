import KoreanLaw.Core

/-! 산업기술혁신 촉진법 -/

namespace KoreanLaw.IndustrialInnovation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 산업기술혁신계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item7s2 ∧ item8

/-- 제6조제4항. 혁신계획 등의 추진체계 중 ‘7명 이내’. -/
abbrev bound6p4 (people : Nat) : Prop :=
  people ≤ 7

/-- 제6조제5항. 혁신계획 등의 추진체계 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제5항제1호. 혁신계획 등의 추진체계 중 ‘10년 이상’. -/
abbrev bound6p5i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제5항제2호. 혁신계획 등의 추진체계 중 ‘10년 이상’. -/
abbrev bound6p5i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제5항제3호. 혁신계획 등의 추진체계 중 ‘10년 이상’. -/
abbrev bound6p5i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제2항. 산업기술혁신을 위한 재원의 확충 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 산업기술혁신을 위한 재원의 확충 중 ‘매년’의 주기. -/
abbrev annual7p3 (years : Nat) : Prop :=
  years = 1

/-- 제11조의2제1항. 국가연구개발사업의 참여제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p1 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7

/-- 제11조의3제1항. 제재부가금의 부과ㆍ징수 중 ‘5배 이내’. -/
abbrev bound11s3p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제11조의3제2항. 제재부가금의 부과ㆍ징수 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의5제1항. 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의2제4항. 공공구매책임자의 지정 등 중 ‘1개월 이내’. -/
abbrev bound17s2p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제37조의4제2항. 산업기술혁신계정의 재원과 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제37조의5제2항. 특정물질사용합리화계정의 재원과 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조제8항. 전문생산기술연구소의 설립 및 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p8 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제42조제8항제7호. 전문생산기술연구소의 설립 및 지원 등 중 ‘6개월 이내’. -/
abbrev bound42p8i7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제8항제7호. 전문생산기술연구소의 설립 및 지원 등 중 ‘1년 이상’. -/
abbrev bound42p8i7n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제43조의2. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제47조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제48조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare48 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제49조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.IndustrialInnovation
