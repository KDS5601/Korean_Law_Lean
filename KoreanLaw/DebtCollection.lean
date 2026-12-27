import KoreanLaw.Core

/-! 채권의 공정한 추심에 관한 법률 -/

namespace KoreanLaw.DebtCollection

/-- 제7조. 동일 채권의 동시 추심 위임 인원 제한. -/
abbrev delegation (simultaneousAgents : Nat) : Prop :=
  simultaneousAgents < 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 채무확인서의 교부 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조. 동일 채권에 관한 복수 채권추심 위임 금지 중 ‘2인 이상’. -/
abbrev bound7 (people : Nat) : Prop :=
  people ≥ 2

/-- 제8조. 채무불이행정보 등록 금지 중 ‘30일 이내’. -/
abbrev bound8 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조. 폭행ㆍ협박 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조. 거짓 표시의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조. 불공정한 행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제15조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount15p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제15조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제15조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound15p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount15p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제16조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare16 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제17조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제17조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제17조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제17조제2항제2호. 과태료 중 ‘2인 이상’. -/
abbrev bound17p2i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제17조제2항제3호. 과태료 중 ‘30일 이내’. -/
abbrev bound17p2i3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount17p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DebtCollection
