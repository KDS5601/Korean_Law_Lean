import KoreanLaw.Core

/-! 금융실명거래 및 비밀보장에 관한 법률 -/

namespace KoreanLaw.FinancialNames

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 금융실명거래 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제2항제1호. 금융실명거래 중 ‘100만원 이하’(원 단위). -/
abbrev amount3p2i1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제4조제1항제2호. 금융거래의 비밀보장 중 ‘5천만원 이상’(원 단위). -/
abbrev amount4p1i2 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제4조제2항. 금융거래의 비밀보장 중 ‘1천만원 이상’(원 단위). -/
abbrev amount4p2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제4조의2제1항. 거래정보등의 제공사실의 통보 중 ‘10일 이내’. -/
abbrev bound4s2p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제4조의2제2항. 거래정보등의 제공사실의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의2제2항. 거래정보등의 제공사실의 통보 중 ‘6개월 이상’. -/
abbrev bound4s2p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제4조의4. 금융위원회의 업무 중 ‘매년’의 주기. -/
abbrev annual4s4 (years : Nat) : Prop :=
  years = 1

/-- 제5조의2제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조의2제2항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의2제2항. 행정처분 중 ‘6개월 이내’. -/
abbrev bound5s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조의2제2항제2호. 행정처분 중 ‘3회 이상’. -/
abbrev bound5s2p2i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제6조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제6조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount6p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제7조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount7p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제8조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare8 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.FinancialNames
