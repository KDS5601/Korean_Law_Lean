import KoreanLaw.Core

/-! 부정수표 단속법 -/

namespace KoreanLaw.BadChecks

/-- 제2조제4항. 제2항·제3항 죄의 수표 회수 또는 미회수 시 소지인의 명시적 반대에 따른 공소 제기 제한. -/
abbrev prosecutionBar (coveredOffense recovered holderObjects mayProsecute : Prop) : Prop :=
  coveredOffense ∧ (recovered ∨ (¬recovered ∧ holderObjects)) → ¬mayProsecute

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 부정수표 발행인의 형사책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제2조제1항. 부정수표 발행인의 형사책임 중 ‘5년 이하’. -/
abbrev bound2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제2조제1항. 부정수표 발행인의 형사책임 중 ‘10배 이하’. -/
abbrev bound2p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 10

/-- 제2조제3항. 부정수표 발행인의 형사책임 중 ‘3년 이하’. -/
abbrev bound2p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제2조제3항. 부정수표 발행인의 형사책임 중 ‘5배 이하’. -/
abbrev bound2p3n2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제4조. 거짓 신고자의 형사책임 중 ‘10년 이하’. -/
abbrev bound4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제4조. 거짓 신고자의 형사책임 중 ‘20만원 이하’(원 단위). -/
abbrev amount4 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제5조. 위조ㆍ변조자의 형사책임 중 ‘1년 이상’. -/
abbrev bound5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제5조. 위조ㆍ변조자의 형사책임 중 ‘10배 이하’. -/
abbrev bound5n2 (multiple : Nat) : Prop :=
  multiple ≤ 10

/-- 제7조제1항. 금융기관의 고발의무 중 ‘48시간 이내’. -/
abbrev bound7p1 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제7조제1항. 금융기관의 고발의무 중 ‘30일 이내’. -/
abbrev bound7p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제2항. 금융기관의 고발의무 중 ‘100만원 이하’(원 단위). -/
abbrev amount7p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.BadChecks
