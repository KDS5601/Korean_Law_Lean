import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 우편환법 -/

namespace KoreanLaw.PostalMoneyOrders

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«우편환» : LegalTerm .postalMoneyOrders :=
  ⟨"우편환", "제2조", "이 법에서 “우편환”이란 우체국에서 발행하는 우편환증서에 의하여 행하여지는 격지자 간의 송금수단을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제2항. 우편환 지급등을 청구하는 공동상속인의 우체국 제출 의무. -/
abbrev consent (paymentRequested otherHeirsWrittenConsentSubmitted : Prop) (heirs : Nat) : Prop :=
  2 ≤ heirs ∧ paymentRequested → otherHeirsWrittenConsentSubmitted

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제1항. 요금반환의 청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 요금반환의 청구 등 중 ‘1년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조제2항. 증명의 요구 등 중 ‘2명 이상’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조. 손해에 대한 면책 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 우편환에 관한 권리의 소멸 중 ‘3년 이내’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조의2. 지급 미청구자에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.PostalMoneyOrders
