import KoreanLaw.Core

/-! 국민건강증진법 -/

namespace KoreanLaw.PublicHealth

/-- 제3조제1항. 책임. -/
abbrev health (state localGov publicInterestRaised healthPromoted : Prop) : Prop :=
  (state ∨ localGov) → publicInterestRaised ∧ healthPromoted

/-- 제3조의2제1항. 보건의 날. -/
abbrev annualDay (month day : Nat) : Prop :=
  month = 4 ∧ day = 7

/-- 제4조제1항. 국민건강증진종합계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound4p1 (years : Nat) : Prop := years = 5

/-- 제4조의2제1항. 실행계획의 수립 등 중 주기 ‘매년’. -/
def intervalYears4s2p1 : Nat := 1

/-- 제5조의2제1항. 위원회의 구성과 운영 중 수치 기준 ‘15인 이내’. -/
abbrev bound5s2p1 (people : Nat) : Prop := people ≤ 15

/-- 제6조의4제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev items6s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의3제3항. 절주문화 조성 및 알코올 남용ㆍ의존 관리 등 중 수치 기준 ‘5년마다’. -/
abbrev bound8s3p3 (years : Nat) : Prop := years = 5

/-- 제9조제9항. 금연을 위한 조치 중 각 호의 결합(어느 하나). -/
abbrev items9p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의5제7항. 금연지도원 중 각 호의 결합(어느 하나). -/
abbrev items9s5p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제3항. 국민건강증진부담금의 부과ㆍ징수 등 중 수치 기준 ‘5일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop := days ≤ 5

/-- 제23조제5항. 국민건강증진부담금의 부과ㆍ징수 등 중 수치 기준 ‘10일 이내’. -/
abbrev bound23p5_1 (days : Nat) : Prop := days ≤ 10

/-- 제23조제5항. 국민건강증진부담금의 부과ㆍ징수 등 중 수치 기준 ‘30일 이상’. -/
abbrev bound23p5_2 (days : Nat) : Prop := 30 ≤ days

/-- 제31조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound31_1 (years : Nat) : Prop := years ≤ 3

/-- 제31조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound31_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제31조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items31s2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조의2. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound31s2_1 (years : Nat) : Prop := years ≤ 1

/-- 제31조의2. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound31s2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제32조. 벌칙 중 수치 기준 ‘100만원 이하’. -/
abbrev bound32 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 100

/-- 제34조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items34p1 (item1 item1s2 item1s3 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제1항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound34p1 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제34조제2항. 과태료 중 수치 기준 ‘300만원 이하’. -/
abbrev bound34p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

/-- 제34조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items34p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제3항. 과태료 중 수치 기준 ‘10만원 이하’. -/
abbrev bound34p3 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 10

end KoreanLaw.PublicHealth
