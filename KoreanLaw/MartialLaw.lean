import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 계엄법 -/

namespace KoreanLaw.MartialLaw

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제5조제2항. 설치 선언. -/
def «설치».«계엄사령부» : Institution .martialLaw :=
  ⟨"계엄사령부", "제5조제2항", .required, "계엄사령관의 계엄업무를 시행하기 위하여 계엄사령부를 둔다. 이 경우 계엄사령관은 계엄사령부의 장이 된다."⟩

/-- 제5조제3항. 설치 선언. -/
def «설치».«지역계엄사령부» : Institution .martialLaw :=
  ⟨"지역계엄사령부", "제5조제3항", .optional, "계엄사령관은 계엄지역이 2개 이상의 도(특별시, 광역시 및 특별자치도를 포함한다)에 걸치는 경우에는 그 직무를 보조할 지구계엄사령부(地區戒嚴司令部)와 지구계엄사령부의 직무를 보조하는 지역계엄사령부를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조의2제2항. 재산의 파괴 또는 소각에 대한 보상 중 ‘10일 이상’. -/
abbrev bound9s2p2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제9조의5. 공탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 비상계엄하의 군사법원 재판권 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제14조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제14조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound14p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound14p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount14p4 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MartialLaw
