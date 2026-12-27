import KoreanLaw.Core

/-! 국방전직교육원법 -/

namespace KoreanLaw.VeteransEmployment

/-- 제7조제1항. 교육원의 원장 포함 이사 정원과 감사 수. -/
abbrev officers (presidents directors auditors : Nat) : Prop :=
  presidents = 1 ∧ presidents ≤ directors ∧ directors ≤ 10 ∧ auditors = 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 임원 중 ‘10명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 10

/-- 제8조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조. 벌칙 중 ‘2년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.VeteransEmployment
