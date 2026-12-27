import KoreanLaw.Core

/-! 선거관리위원회법 -/

namespace KoreanLaw.ElectionCommission

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제12항. 위원의 임명 및 위촉 중 ‘24시간이내’. -/
abbrev bound4p12 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제4조제12항. 위원의 임명 및 위촉 중 ‘24시간이내’. -/
abbrev bound4p12n2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제4조제13항. 위원의 임명 및 위촉 중 ‘3인이내’. -/
abbrev bound4p13 (people : Nat) : Prop :=
  people ≤ 3

/-- 제6조제3항제1호. 상임위원 중 ‘5년이상’. -/
abbrev bound6p3i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제3항제2호. 상임위원 중 ‘5년이상’. -/
abbrev bound6p3i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제3항제3호. 상임위원 중 ‘2년이상’. -/
abbrev bound6p3i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제11조제1항. 회의소집 중 ‘3분의 1이상’. -/
abbrev ratio11p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제11조제1항. 회의소집 중 ‘3분의 1이상’. -/
abbrev ratio11p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제15조의4제2항. 친족 채용사실의 신고 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의5. 국회 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조의5. 국회 보고 중 ‘매년’의 주기. -/
abbrev annual15s5 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 법령에 관한 의견표시등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.ElectionCommission
