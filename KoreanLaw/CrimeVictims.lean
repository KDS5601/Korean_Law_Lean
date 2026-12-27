import KoreanLaw.Core

/-! 범죄피해자 보호법 -/

namespace KoreanLaw.CrimeVictims

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제1항. 기본계획 수립 중 ‘5년마다’. -/
abbrev cycle12p1 (years : Nat) : Prop :=
  years = 5

/-- 제12조제2항. 기본계획 수립 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제13조제2항. 연도별 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual13p2 (years : Nat) : Prop :=
  years = 1

/-- 제14조제3항. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제3항. 범죄피해자보호위원회 중 ‘20명 이내’. -/
abbrev bound15p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제16조. 구조금의 지급요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 구조금의 종류 등 중 ‘2명 이상’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제17조제3항. 구조금의 종류 등 중 ‘2명 이상’. -/
abbrev bound17p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제1항. 유족의 범위 및 순위 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제4항. 유족의 범위 및 순위 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 구조금을 지급하지 아니할 수 있는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제3항. 구조금을 지급하지 아니할 수 있는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제19조제4항. 구조금을 지급하지 아니할 수 있는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 구조금액 중 ‘24개월 이상 48개월 이하’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≥ 24 ∧ months ≤ 48

/-- 제22조제2항. 구조금액 중 ‘2개월 이상 48개월 이하’. -/
abbrev bound22p2 (months : Nat) : Prop :=
  months ≥ 2 ∧ months ≤ 48

/-- 제23조. 외국인에 대한 구조 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의3제2항. 금융정보등의 제공 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의3제3항. 금융정보등의 제공 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조제1항. 구조금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제2항. 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제2항. 형사조정위원회 중 ‘2명 이상’. -/
abbrev bound42p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제46조의2. 경찰관서의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation46s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제47조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound47p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound47p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조. 벌칙 중 ‘1년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare49 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제50조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.CrimeVictims
