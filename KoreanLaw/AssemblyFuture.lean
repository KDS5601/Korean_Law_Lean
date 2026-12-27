import KoreanLaw.Core

/-! 국회미래연구원법 -/

namespace KoreanLaw.AssemblyFuture

/-- 제8조제1항. 국회미래연구원 임원의 한 임기. 연임한 기간은 합산하지 않는다. -/
abbrev officerTerm (years : Nat) : Prop :=
  years = 4

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제6조제1항. 임원 중 ‘10명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 10

/-- 제7조제6항. 임원의 임명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항. 임원의 자격 및 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항제1호. 임원의 자격 및 결격사유 중 ‘10년 이상’. -/
abbrev bound9p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제9조제1항제2호. 임원의 자격 및 결격사유 중 ‘10년 이상’. -/
abbrev bound9p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제9조제2항. 임원의 자격 및 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제2항. 자료의 협조요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 연구결과의 보고 중 ‘매년’의 주기. -/
abbrev annual17p2 (years : Nat) : Prop :=
  years = 1

/-- 제26조. 비밀 유지의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 벌칙 중 ‘2년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제31조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.AssemblyFuture
