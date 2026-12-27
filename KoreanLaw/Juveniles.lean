import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소년법 -/

namespace KoreanLaw.Juveniles

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«소년» : LegalTerm .juveniles :=
  ⟨"소년", "제2조", "이 법에서 \"소년\"이란 19세 미만인 자를 말하며, \"보호자\"란 법률상 감호교육(監護敎育)을 할 의무가 있는 자 또는 현재 감호하는 자를 말한다."⟩

/-- 제2조. 정의 선언. -/
def «정의».«보호자» : LegalTerm .juveniles :=
  ⟨"보호자", "제2조", "이 법에서 \"소년\"이란 19세 미만인 자를 말하며, \"보호자\"란 법률상 감호교육(監護敎育)을 할 의무가 있는 자 또는 현재 감호하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조. 법률상 감호교육 의무가 있거나 현재 감호하는 보호자. -/
abbrev guardian (legalDuty actualCustody : Prop) : Prop :=
  legalDuty ∨ actualCustody

/-- 제4조제1항제2호. 형벌 법령에 저촉되는 행위를 한 촉법소년의 연령 요건. -/
abbrev juvenileOffender (age : Nat) (prohibitedAct : Prop) : Prop :=
  10 ≤ age ∧ age < 14 ∧ prohibitedAct

/-- 제4조제2항. 제1항제2호 또는 제3호의 경우 경찰서장의 직접 송치 의무. -/
abbrev referral (secondGround thirdGround referredDirectly : Prop) : Prop :=
  secondGround ∨ thirdGround → referredDirectly

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 소년 및 보호자 중 ‘19세 미만’. -/
abbrev bound2 (age : Nat) : Prop :=
  age < 19

/-- 제4조제1항. 보호의 대상과 송치 및 통고 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제1항제2호. 보호의 대상과 송치 및 통고 중 ‘10세 이상 14세 미만’. -/
abbrev bound4p1i2 (age : Nat) : Prop :=
  age ≥ 10 ∧ age < 14

/-- 제4조제1항제3호. 보호의 대상과 송치 및 통고 중 ‘10세 이상’. -/
abbrev bound4p1i3 (age : Nat) : Prop :=
  age ≥ 10

/-- 제7조제2항. 형사처분 등을 위한 관할 검찰청으로의 송치 중 ‘19세 이상’. -/
abbrev bound7p2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제18조제1항. 임시조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 임시조치 중 ‘24시간 이내’. -/
abbrev bound18p2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제32조제1항. 보호처분의 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제32조제3항. 보호처분의 결정 중 ‘14세 이상’. -/
abbrev bound32p3 (age : Nat) : Prop :=
  age ≥ 14

/-- 제32조제4항. 보호처분의 결정 중 ‘12세 이상’. -/
abbrev bound32p4 (age : Nat) : Prop :=
  age ≥ 12

/-- 제32조의2제1항. 보호관찰처분에 따른 부가처분 등 중 ‘3개월 이내’. -/
abbrev bound32s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조의2제2항. 보호관찰처분에 따른 부가처분 등 중 ‘1년 이내’. -/
abbrev bound32s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조제1항. 보호처분의 취소 중 ‘19세 이상’. -/
abbrev bound38p1 (age : Nat) : Prop :=
  age ≥ 19

/-- 제38조제2항. 보호처분의 취소 중 ‘10세 미만’. -/
abbrev bound38p2 (age : Nat) : Prop :=
  age < 10

/-- 제38조제2항. 보호처분의 취소 중 ‘10세 미만’. -/
abbrev bound38p2n2 (age : Nat) : Prop :=
  age < 10

/-- 제43조제1항. 항고 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제2항. 항고장의 제출 중 ‘3일 이내’. -/
abbrev bound44p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제51조. 이송 중 ‘19세 이상’. -/
abbrev bound51 (age : Nat) : Prop :=
  age ≥ 19

/-- 제52조제1항. 소년부 송치 시의 신병 처리 중 ‘24시간 이내’. -/
abbrev bound52p1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제52조제1항. 소년부 송치 시의 신병 처리 중 ‘48시간 이내’. -/
abbrev bound52p1n2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제59조. 사형 및 무기형의 완화 중 ‘18세 미만’. -/
abbrev bound59 (age : Nat) : Prop :=
  age < 18

/-- 제60조제1항. 부정기형 중 ‘2년 이상’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제62조. 환형처분의 금지 중 ‘18세 미만’. -/
abbrev bound62 (age : Nat) : Prop :=
  age < 18

/-- 제68조제2항. 보도 금지 중 ‘1년 이하’. -/
abbrev bound68p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제68조제2항. 보도 금지 중 ‘1천만원 이하’(원 단위). -/
abbrev amount68p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제69조. 나이의 거짓 진술 중 ‘1년 이하’. -/
abbrev bound69 (years : Nat) : Prop :=
  years ≤ 1

/-- 제70조제2항. 조회 응답 중 ‘1년 이하’. -/
abbrev bound70p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제70조제2항. 조회 응답 중 ‘1천만원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제71조. 소환의 불응 및 보호자 특별교육명령 불응 중 각 호의 결합(어느 하나). -/
abbrev anyItem71 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제71조. 소환의 불응 및 보호자 특별교육명령 불응 중 ‘300만원 이하’(원 단위). -/
abbrev amount71 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Juveniles
