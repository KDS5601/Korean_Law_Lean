import KoreanLaw.Core

/-! 보행안전 및 편의증진에 관한 법률 -/

namespace KoreanLaw.Pedestrians

/-- 제3조제4항. 보행환경이 부적절한 경우 보행자에게 불리한 책임 부과 또는 법 적용ㆍ해석 제한. -/
abbrev protection (safeEnvironment specialCircumstance adverseLiability adverseApplication
    adverseInterpretation : Prop) : Prop :=
  ¬safeEnvironment ∧ ¬specialCircumstance →
    ¬adverseLiability ∧ ¬adverseApplication ∧ ¬adverseInterpretation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 보행안전 및 편의증진 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 국가보행안전 및 편의증진 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 국가보행안전 및 편의증진 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조제4항. 국가보행안전 및 편의증진 기본계획의 수립 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation7p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조의2제1항. 지역보행안전 및 편의증진 기본계획의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의2제1항. 지역보행안전 및 편의증진 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조의2제2항. 지역보행안전 및 편의증진 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조의2제4항. 지역보행안전 및 편의증진 기본계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 연차별 실행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 연차별 실행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual8p2 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 보행환경개선사업의 시행 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제12조제1항. 보행환경개선지구의 관리 중 ‘매년’의 주기. -/
abbrev annual12p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제2항. 불법시설물의 우선 정비 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제1항. 보행자전용길 등의 관리 중 ‘매년’의 주기. -/
abbrev annual19p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 개발사업 등의 시행 시 보행환경 검토 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조의2제2항. 보행안전지수의 산정 및 공표 중 ‘매년’의 주기. -/
abbrev annual26s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제29조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound29p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조제1항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.Pedestrians
