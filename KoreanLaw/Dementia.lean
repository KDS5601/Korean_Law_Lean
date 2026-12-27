import KoreanLaw.Core

/-! 치매관리법 -/

namespace KoreanLaw.Dementia

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 치매극복의 날 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 치매관리종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 치매관리종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제4항. 치매관리종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제6항. 치매관리종합계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 위원회의 구성 중 ‘20명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조제2항. 치매연구사업 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제12조의3제1항. 성년후견제 이용지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제1항. 치매실태조사의 실시 중 ‘5년마다’. -/
abbrev cycle14s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제15조제1항. 자료제공의 협조 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제2항. 자료제공의 협조 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의3제7항. 공립요양병원의 설치 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조. 벌칙 중 ‘2년 이하’. -/
abbrev bound21 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.Dementia
