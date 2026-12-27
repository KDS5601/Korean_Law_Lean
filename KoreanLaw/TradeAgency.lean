import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대한무역투자진흥공사법 -/

namespace KoreanLaw.TradeAgency

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제10조제2항. 설치 선언. -/
def «설치».«방산물자교역지원센터» : Institution .tradeAgency :=
  ⟨"방산물자교역지원센터", "제10조제2항", .required, "공사는 제1항제8호의 업무를 효과적으로 수행하기 위하여 방산물자교역지원센터를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제2항. 제1항제3호·제2호 적립금 순차 보전 후 남은 손실의 정부 보전 가능성. -/
abbrev lossCoverage (governmentMayCoverResidual : Prop) (loss reserveThree reserveTwo : Nat) : Prop
    :=
  loss > reserveThree + reserveTwo → governmentMayCoverResidual

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제1항제2호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio12p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제16조. 벌칙 중 ‘2년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제17조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.TradeAgency
