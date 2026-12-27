import KoreanLaw.Core

/-! 범죄수익은닉의 규제 및 처벌 등에 관한 법률 -/

namespace KoreanLaw.CriminalProceeds

/-- 제5조제2항. 금융회사 종사자의 신고 예정 또는 완료 사실을 거래 상대방과 관계자에게 누설할 수 없음. -/
abbrev noTippingOff (planned reported toldCounterparty toldAssociate : Prop) : Prop :=
  planned ∨ reported → ¬toldCounterparty ∧ ¬toldAssociate

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 범죄수익등의 은닉 및 가장 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제1항. 범죄수익등의 은닉 및 가장 중 ‘5년 이하’. -/
abbrev bound3p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제3조제1항. 범죄수익등의 은닉 및 가장 중 ‘3천만원 이하’(원 단위). -/
abbrev amount3p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제3조제3항. 범죄수익등의 은닉 및 가장 중 ‘2년 이하’. -/
abbrev bound3p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제3조제3항. 범죄수익등의 은닉 및 가장 중 ‘1천만원 이하’(원 단위). -/
abbrev amount3p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제4조. 범죄수익등의 수수 중 ‘3년 이하’. -/
abbrev bound4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제4조. 범죄수익등의 수수 중 ‘2천만원 이하’(원 단위). -/
abbrev amount4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제5조제3항. 금융회사등의 신고 등 중 ‘2년 이하’. -/
abbrev bound5p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제5조제3항. 금융회사등의 신고 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount5p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제7조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare7 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제11조. 국제 공조 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.CriminalProceeds
