import KoreanLaw.Core

/-! 국가지식정보 연계 및 활용 촉진에 관한 법률 -/

namespace KoreanLaw.KnowledgeInformation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application5p2 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제6조제1항. 기본계획의 수립ㆍ시행 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제2항. 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제7조. 관계기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제2항. 국가지식정보위원회 중 ‘20명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제14조제2항. 통합플랫폼의 구축ㆍ운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제2항. 현황조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.KnowledgeInformation
