import KoreanLaw.Core

/-! 한국토지주택공사법 -/

namespace KoreanLaw.HousingCorporation

/-- 제26조제1항. 공사 현직 및 퇴직 후 10년 미경과 임직원의 미공개정보 거래 이용·타인 이용 금지. -/
abbrev nonpublicInformation (currentStaff formerStaff nonpublicWorkInfo usedInTrade enabledOthers :
    Prop) (yearsSinceExit : Nat) : Prop :=
  (currentStaff ∨ (formerStaff ∧ yearsSinceExit < 10)) ∧ nonpublicWorkInfo → ¬usedInTrade ∧
    ¬enabledOthers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제6항. 공사채의 발행 중 ‘매년’의 주기. -/
abbrev annual10p6 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항제2호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio11p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제11조제1항제3호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio11p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제11조제1항제4호. 손익금의 처리 중 ‘10분의 4 이상’. -/
abbrev ratio11p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 4 * base

/-- 제14조제1항. 매입한 토지의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제1항. 토지의 공급 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조의2제1항. 임직원 부동산 거래에 대한 정기조사 중 ‘매년’의 주기. -/
abbrev annual26s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제26조의3제2항. 준법감시관 중 ‘5년 이상’. -/
abbrev bound26s3p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제26조의3제3항. 준법감시관 중 ‘매년’의 주기. -/
abbrev annual26s3p3 (years : Nat) : Prop :=
  years = 1

/-- 제26조의4. 부패방지교육 중 ‘1회 이상’. -/
abbrev bound26s4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제26조의4. 부패방지교육 중 ‘매년’의 주기. -/
abbrev annual26s4 (years : Nat) : Prop :=
  years = 1

/-- 제28조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조제2항. 벌칙 중 ‘3배 이상 5배 이하’. -/
abbrev bound28p2n2 (multiple : Nat) : Prop :=
  multiple ≥ 3 ∧ multiple ≤ 5

/-- 제28조제2항. 벌칙 중 ‘10억원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제28조제3항. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount28p3 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제28조제3항제1호. 벌칙 중 ‘5년 이상’. -/
abbrev bound28p3i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제28조제3항제1호. 벌칙 중 ‘50억원 이상’(원 단위). -/
abbrev amount28p3i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제28조제3항제2호. 벌칙 중 ‘3년 이상’. -/
abbrev bound28p3i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제28조제3항제2호. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount28p3i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제28조제3항제2호. 벌칙 중 ‘50억원 미만’(원 단위). -/
abbrev amount28p3i2n2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제29조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.HousingCorporation
