import KoreanLaw.Core

/-! 이자제한법 -/

namespace KoreanLaw.InterestLimit

/-- 제3조. 선이자 공제액 중 원본에 충당한 것으로 보는 부분(원).
최고이자액은 실제 수령액을 원본으로 하여 해당 기간에 대해 별도로 계산한다. -/
def principalCredit (deducted maximumOnReceived : Nat) : Nat :=
  deducted - maximumOnReceived

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제5항. 이자의 최고한도 중 ‘10만원 미만’(원 단위). -/
abbrev amount2p5 (won : Nat) : Prop :=
  won < 100000

/-- 제8조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount8p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.InterestLimit
