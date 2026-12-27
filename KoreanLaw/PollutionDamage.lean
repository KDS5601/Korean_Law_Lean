import KoreanLaw.Core

/-! 환경오염피해 배상책임 및 구제에 관한 법률 -/

namespace KoreanLaw.PollutionDamage

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제17조제2항. 환경책임보험의 가입 의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제4항제1호. 환경책임보험의 운영ㆍ관리 중 ‘1개월 이내’. -/
abbrev bound19p4i1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제23조제1항. 환경오염피해 구제 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 환경오염피해 구제 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 구제급여의 신청 및 지급 중 ‘30일 이내’. -/
abbrev bound25p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조제4항. 구제급여의 신청 및 지급 중 ‘60일 이내’. -/
abbrev bound25p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제25조제5항. 구제급여의 신청 및 지급 중 ‘30일 이내’. -/
abbrev bound25p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제4항. 유족의 범위 및 순위 중 ‘2명 이상’. -/
abbrev bound27p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제27조제5항. 유족의 범위 및 순위 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 재심사청구의 제기 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 재심사청구의 제기 중 ‘90일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제30조제1항. 재심사청구에 대한 심리ㆍ결정 중 ‘30일 이내’. -/
abbrev bound30p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제43조제1항. 행정처분 등 중 ‘6개월 이내’. -/
abbrev bound43p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare48 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제49조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제2항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PollutionDamage
