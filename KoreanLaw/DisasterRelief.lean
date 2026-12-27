import KoreanLaw.Core

/-! 재해구호법 -/

namespace KoreanLaw.DisasterRelief

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제1항. 임시주거시설의 사용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제1항. 재해구호계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 재해구호계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 재해구호계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 재해구호기금의 적립 등 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조제1항. 재해구호기금의 최저적립액 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조의3제2항. 재해구호 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의4제1항. 전문인력 양성기관 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항제2호. 의연금품의 모집허가 중 ‘1년 이내’. -/
abbrev bound17p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제5항. 의연금품의 모집허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p5 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제6항. 의연금품의 모집허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제3항. 의연금품의 접수장소 등 중 ‘5일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제23조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제23조제1항제3호. 허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound23p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제26조제1항. 의연금품의 배분 및 사용 등 중 ‘7일 이내’. -/
abbrev bound26p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제26조의2제4항. 의연금 회계 중 ‘3개월 이내’. -/
abbrev bound26s2p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제1항. 협회의 정관 중 각 호의 결합(모두). -/
abbrev allItems32p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제33조의4제1항. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 item5s2 item6 item6s2 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item7 ∨ item7s2 ∨ item8

/-- 제34조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare35 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제36조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제36조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DisasterRelief
