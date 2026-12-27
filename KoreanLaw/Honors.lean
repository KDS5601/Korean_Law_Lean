import KoreanLaw.Core

/-! 상훈법 -/

namespace KoreanLaw.Honors

/-- 제8조의2제1항. 서훈 확정 또는 취소일부터 대상자와 사유의 관보 게재 기한. -/
abbrev gazette (confirmed cancelled namePublished reasonPublished : Prop) (days : Nat) : Prop :=
  confirmed ∨ cancelled → namePublished ∧ reasonPublished ∧ days ≤ 60

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 서훈의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항제3호. 서훈의 취소 등 중 ‘1년 이상’. -/
abbrev bound8p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조의2제1항. 서훈의 공표 중 ‘60일 이내’. -/
abbrev bound8s2p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제38조제2항. 자료제출 및 벌칙 중 ‘5년 이하’. -/
abbrev bound38p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제38조제2항. 자료제출 및 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제39조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound39 (months : Nat) : Prop :=
  months ≤ 6

/-- 제39조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제40조. 벌칙 중 ‘1년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Honors
