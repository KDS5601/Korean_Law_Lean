import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 집행관법 -/

namespace KoreanLaw.EnforcementOfficers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제24조. 설치 선언. -/
def «설치».«집행관징계위원회» : Institution .enforcementOfficers :=
  ⟨"집행관징계위원회", "제24조", .required, "집행관의 징계처분을 의결하기 위하여 소속 지방법원에 집행관징계위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제2항. 집행관의 임기와 연임 금지. -/
abbrev term (years renewals : Nat) : Prop :=
  years = 4 ∧ renewals = 0

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 임명 중 ‘10년 이상’. -/
abbrev bound3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제23조제1항. 징계처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제2항. 징계처분 중 ‘1개월 이상’. -/
abbrev bound23p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제23조제2항. 징계처분 중 ‘1년 이하’. -/
abbrev bound23p2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제26조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제26조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.EnforcementOfficers
