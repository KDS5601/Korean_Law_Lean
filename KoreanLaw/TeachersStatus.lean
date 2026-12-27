import KoreanLaw.Core

/-! 교원의 지위 향상 및 교육활동 보호를 위한 특별법 -/

namespace KoreanLaw.TeachersStatus

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 교원소청심사위원회의 설치 중 ‘9명 이상 12명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 12

/-- 제8조제1항. 위원의 자격과 임명 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제1항제1호. 위원의 자격과 임명 중 ‘5년 이상’. -/
abbrev bound8p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제8조제1항제2호. 위원의 자격과 임명 중 ‘10년 이상’. -/
abbrev bound8p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제8조의2제1항. 위원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 소청심사의 청구 등 중 ‘30일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제1항. 소청심사 결정 등 중 ‘60일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제10조제3항. 소청심사 결정 등 중 ‘30일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제4항. 소청심사 결정 등 중 ‘30일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조의4제1항. 이행강제금 중 ‘2천만원 이하’(원 단위). -/
abbrev amount10s4p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제10조의4제4항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual10s4p4 (years : Nat) : Prop :=
  years = 1

/-- 제10조의5제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제1항. 교원지위향상심의회의 설치 중 ‘7명 이내’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≤ 7

/-- 제13조제1항. 교원지위향상심의회의 설치 중 ‘5명 이내’. -/
abbrev bound13p1n2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제14조제2항. 교원의 교육활동 보호에 관한 종합계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle14p2 (years : Nat) : Prop :=
  years = 5

/-- 제14조제3항. 교원의 교육활동 보호에 관한 종합계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems14p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제14조제6항. 교원의 교육활동 보호에 관한 종합계획의 수립ㆍ시행 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제7항. 교원의 교육활동 보호에 관한 종합계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual14p7 (years : Nat) : Prop :=
  years = 1

/-- 제15조제1항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제3항. 교권보호위원회의 설치ㆍ운영 중 ‘10분의 2 이상’. -/
abbrev ratio18p3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제19조. 교육활동 침해행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 교육활동 침해행위 예방교육 중 ‘1회 이상’. -/
abbrev bound24p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제24조제1항. 교육활동 침해행위 예방교육 중 ‘매년’의 주기. -/
abbrev annual24p1 (years : Nat) : Prop :=
  years = 1

/-- 제25조제2항. 교육활동 침해학생에 대한 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제25조제7항. 교육활동 침해학생에 대한 조치 등 중 ‘14일 이내’. -/
abbrev bound25p7 (days : Nat) : Prop :=
  days ≤ 14

/-- 제26조제2항. 교육활동 침해 보호자 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제4항. 교육활동 침해 보호자 등에 대한 조치 중 ‘14일 이내’. -/
abbrev bound26p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제31조제1항. 교원의 근무환경 실태조사 중 ‘3년마다’. -/
abbrev cycle31p1 (years : Nat) : Prop :=
  years = 3

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조. 벌칙 중 ‘1년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.TeachersStatus
