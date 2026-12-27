import KoreanLaw.Core

/-! 산업전환에 따른 고용안정 지원 등에 관한 법률 -/

namespace KoreanLaw.IndustrialTransition

/-- 제9조제2항. 고용영향 사전평가와 고용정책심의회의 긴급지원 결정에 따른 대책 수립 의무. -/
abbrev supportMeasures (assessed urgencyDecided measuresDrawnUp : Prop) : Prop :=
  assessed ∧ urgencyDecided → measuresDrawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 산업전환에 따른 고용안정 지원 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 산업전환에 따른 고용안정 지원 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제8조제1항. 고용영향 사전평가 중 ‘5년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 고용영향 사전평가 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제8조제3항. 고용영향 사전평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제2항. 산업전환에 따른 고용안정 등 지원체계 구축 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제13조제4항. 산업전환에 따른 고용안정 등 지원체계 구축 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제3항. 관계 기관 간의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.IndustrialTransition
