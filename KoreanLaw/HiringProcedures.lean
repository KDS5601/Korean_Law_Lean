import KoreanLaw.Core

/-! 채용절차의 공정화에 관한 법률 -/

namespace KoreanLaw.HiringProcedures

/-- 제3조. 상시 근로자 수와 국가ㆍ지방자치단체 공무원 채용의 적용 제외. -/
abbrev covered (regularWorkers : Nat) (stateOrLocalGovernment recruitingOfficials : Prop) : Prop :=
  30 ≤ regularWorkers ∧ ¬(stateOrLocalGovernment ∧ recruitingOfficials)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용범위 중 ‘30명 이상’. -/
abbrev bound3 (people : Nat) : Prop :=
  people ≥ 30

/-- 제4조의2. 채용강요 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조. 벌칙 중 ‘5년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제17조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제17조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제17조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount17p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.HiringProcedures
