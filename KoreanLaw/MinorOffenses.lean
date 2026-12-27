import KoreanLaw.Core

/-! 경범죄 처벌법 -/

namespace KoreanLaw.MinorOffenses

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 경범죄의 종류 중 ‘10만원 이하’(원 단위). -/
abbrev amount3p1 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제3조제2항. 경범죄의 종류 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조제2항. 경범죄의 종류 중 ‘20만원 이하’(원 단위). -/
abbrev amount3p2 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제3조제3항. 경범죄의 종류 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제3항. 경범죄의 종류 중 ‘60만원 이하’(원 단위). -/
abbrev amount3p3 (won : Nat) : Prop :=
  won ≤ 600000

/-- 제6조제2항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제1항. 범칙금의 납부 중 ‘10일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조제1항. 범칙금의 납부 중 ‘5일 이내’. -/
abbrev bound8p1n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제8조제2항. 범칙금의 납부 중 ‘20일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제9조제1항. 통고처분 불이행자 등의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.MinorOffenses
