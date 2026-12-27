import KoreanLaw.Core

/-! 국회에서의 증언ㆍ감정 등에 관한 법률 -/

namespace KoreanLaw.AssemblyTestimony

/-- 제3조제4항. 나이 또는 선서 취지 이해 여부에 따른 선서 금지 사유. -/
abbrev oathBarred (age : Nat) (understandsOath : Prop) : Prop :=
  age < 16 ∨ ¬understandsOath

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제4항. 증언 등의 거부 중 ‘16세 미만’. -/
abbrev bound3p4 (age : Nat) : Prop :=
  age < 16

/-- 제4조제1항. 공무상 비밀에 관한 증언ㆍ서류등의 제출 중 ‘5일 이내’. -/
abbrev bound4p1 (days : Nat) : Prop :=
  days ≤ 5

/-- 제4조제3항. 공무상 비밀에 관한 증언ㆍ서류등의 제출 중 ‘7일 이내’. -/
abbrev bound4p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제5조의3제1항. 공시송달 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조의3제2항. 공시송달 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 불출석 등의 죄 중 ‘3년 이하’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조제1항. 불출석 등의 죄 중 ‘1천만원 이상’(원 단위). -/
abbrev amount12p1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제12조제1항. 불출석 등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount12p1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제13조제1항. 국회모욕의 죄 중 ‘5년 이하’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제13조제1항. 국회모욕의 죄 중 ‘1천만원 이상’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제13조제1항. 국회모욕의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount13p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제13조제2항. 국회모욕의 죄 중 ‘5년 이하’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조제1항. 위증 등의 죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제15조제1항. 고발 중 ‘3분의 1 이상’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제15조의2제1항. 수사기간 등 중 ‘2개월 이내’. -/
abbrev bound15s2p1 (months : Nat) : Prop :=
  months ≤ 2

end KoreanLaw.AssemblyTestimony
