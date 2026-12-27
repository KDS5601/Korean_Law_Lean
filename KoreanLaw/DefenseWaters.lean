import KoreanLaw.Core

/-! 방어해면법 -/

namespace KoreanLaw.DefenseWaters

/-- 제10조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제8조 또는 제9조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 퇴거의 강제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제8조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount8p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제8조제2항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount8p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제9조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조. 벌칙 중 ‘1년 이하’. -/
abbrev bound9 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount9 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제10조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare10 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.DefenseWaters
