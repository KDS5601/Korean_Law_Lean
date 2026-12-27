import KoreanLaw.Core

/-! 교육환경 보호에 관한 법률 -/

namespace KoreanLaw.SchoolEnvironment

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 교육환경보호기본계획 등의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 교육환경보호기본계획 등의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제2항. 시ㆍ도교육환경보호위원회 등 중 ‘15명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제5조제3항제4호. 시ㆍ도교육환경보호위원회 등 중 ‘5년 이상’. -/
abbrev bound5p3i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제4항. 교육환경평가서의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제3항. 교육환경보호구역의 설정 등 중 ‘30일 이내’. -/
abbrev bound8p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제4항. 교육환경보호구역의 설정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의2제3항. 교육환경보호구역에서의 옥외집회 및 시위의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의2제4항. 교육환경보호구역에서의 옥외집회 및 시위의 제한 등 중 ‘2일 이내’. -/
abbrev bound9s2p4 (days : Nat) : Prop :=
  days ≤ 2

/-- 제10조제4항. 금지행위 등에 대한 조치 중 ‘1개월 이내’. -/
abbrev bound10p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제16조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제16조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount16p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제17조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.SchoolEnvironment
