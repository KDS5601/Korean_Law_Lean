import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 유사수신행위의 규제에 관한 법률 -/

namespace KoreanLaw.DepositTaking

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«유사수신행위» : LegalTerm .depositTaking :=
  ⟨"유사수신행위", "제2조", "이 법에서 \"유사수신행위\"란 다른 법령에 따른 인가ㆍ허가를 받지 아니하거나 등록ㆍ신고(「특정 금융거래정보의 보고 및 이용 등에 관한 법률」 제7조에 따른 신고를 포함한다) 등을 하지 아니하고 불특정 다수인으로부터 자금[가상자산(「가상자산 이용자 보호 등에 관한 법률」 제2조제1호의 가상자산을 말한다)을 포함한다]을 조달하는 것을 업(業)으로 하는 행위로서 다음 각 호의 어느 하나에 해당하는 행위를 말한다.\n1. 장래에 출자금의 전액 또는 이를 초과하는 금액을 지급할 것을 약정하고 출자금을 받는 행위\n2. 장래에 원금의 전액 또는 이를 초과하는 금액을 지급할 것을 약정하고 예금ㆍ적금ㆍ부금ㆍ예탁금 등의 명목으로 금전을 받는 행위\n3. 장래에 발행가액(發行價額) 또는 매출가액 이상으로 재매입(再買入)할 것을 약정하고 사채(社債)를 발행하거나 매출하는 행위\n4. 장래의 경제적 손실을 금전이나 유가증권으로 보전(補塡)하여 줄 것을 약정하고 회비 등의 명목으로 금전을 받는 행위"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 유사수신행위 목적의 불특정 다수인 대상 표시·광고 금지. -/
abbrev advertising (purpose generalPublic display ad : Prop) : Prop :=
  purpose ∧ generalPublic → ¬display ∧ ¬ad

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제6조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount6p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제6조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound6p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제6조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount6p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제7조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare7 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제8조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount8p1 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.DepositTaking
