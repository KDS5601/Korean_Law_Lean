import KoreanLaw.Core

/-! 사회복지사 등의 처우 및 지위 향상을 위한 법률 -/

namespace KoreanLaw.SocialWorkers

/-- 제3조의4제1항. 업무상 적정범위를 넘는 고통 유발 또는 근무환경 악화의 금지. -/
abbrev workplaceRights (beyondScope physicalPain mentalPain worsenedEnvironment : Prop) : Prop :=
  beyondScope → ¬physicalPain ∧ ¬mentalPain ∧ ¬worsenedEnvironment

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제4항. 사회복지사 등의 처우개선과 신분보장 중 ‘3년마다’. -/
abbrev cycle3p4 (years : Nat) : Prop :=
  years = 3

/-- 제4조의3제1항. 회원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조. 재원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제2항. 예산과 결산, 준비금의 적립 등 중 ‘3개월 이내’. -/
abbrev bound8p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제1항. 행정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount10p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SocialWorkers
