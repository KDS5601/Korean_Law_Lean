import KoreanLaw.Core

/-! 전자상거래 등에서의 소비자보호에 관한 법률 -/

namespace KoreanLaw.ElectronicCommerce

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제3항. 배송사업자 등의 협력 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조의2제3항. 전자게시판서비스 제공자의 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 신원 및 거래조건에 대한 정보의 제공 중 각 호의 결합(모두). -/
abbrev allItems13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제15조제1항. 재화등의 공급 등 중 ‘7일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제17조제2항. 청약철회등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제3항. 청약철회등 중 ‘3개월 이내’. -/
abbrev bound17p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조제3항. 청약철회등 중 ‘30일 이내’. -/
abbrev bound17p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제2항. 청약철회등의 효과 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 청약철회등의 효과 중 ‘100분의 40 이내’. -/
abbrev ratio18p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제20조의4제2항. 개인 간 거래에 관한 통신판매중개업자의 의무와 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조의5제2항. 국내대리인의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의5제6항. 국내대리인의 지정 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20s5p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제1항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제21조의2제1항. 온라인 인터페이스 운영에 있어서 금지되는 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제1항. 소비자피해보상보험계약등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제3항. 소비자피해보상보험계약등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조제2항. 위반행위의 시정권고 중 ‘10일 이내’. -/
abbrev bound31p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제32조제1항. 시정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제2항. 시정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제4항. 시정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제4항. 시정조치 등 중 ‘1년 이내’. -/
abbrev bound32p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조의2제3항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems32s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제32조의3제1항. 이행강제금 중 ‘200만원 이하’(원 단위). -/
abbrev amount32s3p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제32조의4제2항. 임시중지명령 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation32s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조의4제4항. 임시중지명령 중 ‘7일 이내’. -/
abbrev bound32s4p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조. 벌칙 중 ‘3년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제43조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제44조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare44 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제45조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제45조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제45조제2항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount45p2n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제45조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount45p2n3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제45조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount45p2n4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p3 (item1 item1s2 item1s3 item1s4 item1s5 item1s6 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제45조제3항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount45p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제45조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p4 (item1 item2 item3 item4 item5 item5s2 item5s3 item5s4 item5s5 item6 item6s2 item6s3 item6s4 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item5s5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item7 ∨ item8

/-- 제45조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount45p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조제5항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount45p5 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ElectronicCommerce
