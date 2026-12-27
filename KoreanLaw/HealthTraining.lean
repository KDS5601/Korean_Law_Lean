import KoreanLaw.Core

/-! 한국보건복지인재원법 -/

namespace KoreanLaw.HealthTraining

/-- 제7조제1항. 인재원의 원장·상임이사 포함 이사 정원과 감사. -/
abbrev officers (heads executives directors auditors : Nat) : Prop :=
  heads = 1 ∧ executives = 1 ∧ heads + executives ≤ directors ∧ directors ≤ 11 ∧ auditors = 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제1항. 임원 중 ‘11명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제22조. 벌칙 중 ‘2년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제23조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.HealthTraining
