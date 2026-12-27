import KoreanLaw.Core

/-! 재외동포의 출입국과 법적 지위에 관한 법률 -/

namespace KoreanLaw.OverseasStatus

/-- 제6조제2항. 신고한 국내거소 이전 후 기한 내에 신거소 관할 기관에 신고할 의무. -/
abbrev moveReport (moved reportedToNewAuthority : Prop) (elapsedDays : Nat) : Prop :=
  moved → reportedToNewAuthority ∧ elapsedDays ≤ 14

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제2항. 재외동포체류자격의 부여 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제2항. 국내거소신고 중 ‘14일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제2항. 부동산거래 등 중 ‘1년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조. 외국환거래 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조. 건강보험 중 ‘90일 이상’. -/
abbrev bound14 (days : Nat) : Prop :=
  days ≥ 90

/-- 제17조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제17조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.OverseasStatus
