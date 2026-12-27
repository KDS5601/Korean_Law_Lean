import KoreanLaw.Core

/-! 한국환경공단법 -/

namespace KoreanLaw.EnvironmentCorporation

/-- 제18조제2항. 공단 실시계획 변경 시 기후에너지환경부장관 승인과 경미한 사항 변경 후 즉시 보고. -/
abbrev change (revising minor approved promptlyReported : Prop) : Prop :=
  (revising ∧ ¬minor → approved) ∧ (revising ∧ minor → promptlyReported)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제28조제3항. 예산과 결산 등 중 ‘2개월 이내’. -/
abbrev bound28p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제33조. 벌칙 중 ‘2년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제34조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.EnvironmentCorporation
