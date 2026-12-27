import KoreanLaw.Core

/-! 국민연금과 직역연금의 연계에 관한 법률 -/

namespace KoreanLaw.PensionLinkage

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 「국민연금법」과의 관계 중 ‘1년 미만’. -/
abbrev bound4p2 (years : Nat) : Prop :=
  years < 1

/-- 제5조제2항. 직역연금법과의 관계 중 ‘1년 미만’. -/
abbrev bound5p2 (years : Nat) : Prop :=
  years < 1

/-- 제5조제4항. 직역연금법과의 관계 중 ‘1년 이상’. -/
abbrev bound5p4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조제1항. 연계의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제4항. 연계의 신청 등 중 ‘6개월 이상’. -/
abbrev bound8p4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제10조제1항. 연계노령연금 및 연계퇴직연금의 수급권자 중 ‘65세 이상’. -/
abbrev bound10p1 (age : Nat) : Prop :=
  age ≥ 65

/-- 제11조제2호. 연계노령연금액 중 ‘10년 미만’. -/
abbrev bound11i2 (years : Nat) : Prop :=
  years < 10

/-- 제16조제3항. 연계급여의 청구 및 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 연계급여의 미발생 시 납부된 연금보험료 등의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 사망 신고 등 중 ‘1개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제24조제1항. 사망 신고 등 중 ‘1개월 이내’. -/
abbrev bound24p1n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제29조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound29p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.PensionLinkage
