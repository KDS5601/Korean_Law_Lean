import KoreanLaw.Core

/-! 공익신탁법 -/

namespace KoreanLaw.CharitableTrusts

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 인가 요건 중 각 호의 결합(모두). -/
abbrev allItems4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제1항. 인가 절차 중 ‘3개월 이내’. -/
abbrev bound5p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조제2항. 인가 조건 중 ‘2개월 이내’. -/
abbrev bound6p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제8조제1항. 변경신고 중 ‘14일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제5항. 신탁재산의 운용 중 ‘3년 이내’. -/
abbrev bound11p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조제1항. 운용소득의 사용 중 ‘100분의 70 이상’. -/
abbrev ratio12p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제14조제1항. 신탁사무의 위임 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 사업계획서 등의 제출 중 ‘2개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제22조제1항. 공익신탁 인가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 벌칙 중 ‘3년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조. 벌칙 중 ‘1년 이하’. -/
abbrev bound31 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제33조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.CharitableTrusts
