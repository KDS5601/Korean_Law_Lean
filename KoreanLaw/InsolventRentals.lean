import KoreanLaw.Core

/-! 부도공공건설임대주택 임차인 보호를 위한 특별법 -/

namespace KoreanLaw.InsolventRentals

/-- 제5조. 주택매입사업시행자와 임차인의 합의가 없는 경우 경매에 의한 매입. -/
abbrev purchase (agreed auction : Prop) : Prop :=
  ¬agreed → auction

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제17조. 벌칙 중 ‘2년 이하’. -/
abbrev bound17 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount17 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.InsolventRentals
