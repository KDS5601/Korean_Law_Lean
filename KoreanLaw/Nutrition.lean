import KoreanLaw.Core

/-! 국민영양관리법 -/

namespace KoreanLaw.Nutrition

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 국민영양관리기본계획 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 국민영양관리기본계획 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제1항. 국민영양관리시행계획 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제2항. 영양관리를 위한 영양 및 식생활 조사 중 ‘매년’의 주기. -/
abbrev annual13p2 (years : Nat) : Prop :=
  years = 1

/-- 제13조제3항. 영양관리를 위한 영양 및 식생활 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 영양사의 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조의2제1항. 실태 등의 신고 중 ‘3년마다’. -/
abbrev cycle20s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제21조제1항. 면허취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항제3호. 면허취소 등 중 ‘3회 이상’. -/
abbrev bound21p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제21조제2항. 면허취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2항. 면허취소 등 중 ‘6개월 이내’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조의2제2항. 임상영양사의 자격취소 등 중 ‘3회 이상’. -/
abbrev bound23s2p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제28조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제2항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Nutrition
