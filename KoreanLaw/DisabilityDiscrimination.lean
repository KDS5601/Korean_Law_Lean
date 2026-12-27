import KoreanLaw.Core

/-! 장애인차별금지 및 권리구제 등에 관한 법률 -/

namespace KoreanLaw.DisabilityDiscrimination

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제15호. ‘복지시설 등’의 정의 중 ‘1인 이상’. -/
abbrev bound3i15 (people : Nat) : Prop :=
  people ≥ 1

/-- 제4조제1항. 차별행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제4조제3항. 차별행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의2제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle8s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제8조의2제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제43조제1항. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제1항. 시정명령의 확정 중 ‘30일 이내’. -/
abbrev bound44p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제49조제1항. 차별행위 중 ‘3년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제1항. 차별행위 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.DisabilityDiscrimination
