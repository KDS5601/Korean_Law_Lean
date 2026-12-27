import KoreanLaw.Core

/-! 학교 밖 청소년 지원에 관한 법률 -/

namespace KoreanLaw.OutOfSchoolYouth

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제5조제1항. 학교 밖 청소년 지원계획 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 실태조사 중 ‘2년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 2

/-- 제6조제3항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 학교 밖 청소년 지원 위원회 중 ‘15명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제12조의2제1항. 지원센터의 평가 중 ‘3년마다’. -/
abbrev cycle12s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제13조제1항. 지원센터의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제5항. 지원센터에의 연계 중 ‘6개월 이내’. -/
abbrev bound15p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제5항. 지원센터에의 연계 중 ‘6개월 이내’. -/
abbrev bound15p5n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조. 벌칙 중 ‘3년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제21조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.OutOfSchoolYouth
