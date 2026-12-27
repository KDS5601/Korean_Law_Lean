import KoreanLaw.Core

/-! 국가초고성능컴퓨터 활용 및 육성에 관한 법률 -/

namespace KoreanLaw.Supercomputing

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 국가초고성능컴퓨팅 육성 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p2 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 국가초고성능컴퓨팅 육성 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제1항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 국가초고성능컴퓨팅위원회 중 ‘20명 이내’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제7조제4항. 국가초고성능컴퓨팅위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제4항. 국가초고성능컴퓨팅센터 중 ‘매년’의 주기. -/
abbrev annual9p4 (years : Nat) : Prop :=
  years = 1

/-- 제15조제2항. 초고성능컴퓨팅 연구개발 활동 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.Supercomputing
