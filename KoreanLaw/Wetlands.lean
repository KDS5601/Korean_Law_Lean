import KoreanLaw.Core

/-! 습지보전법 -/

namespace KoreanLaw.Wetlands

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 습지조사 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제1항. 습지보전기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 습지보전기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조의2제2항. 국가습지심의위원회의 설치 등 중 ‘30명 이내’. -/
abbrev bound5s2p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제5조의2제4항. 국가습지심의위원회의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 습지지역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2항. 습지지역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 보전계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제13조제1항. 행위 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제5항. 행위 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조. 벌칙 중 ‘3년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조. 벌칙 중 ‘2년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Wetlands
