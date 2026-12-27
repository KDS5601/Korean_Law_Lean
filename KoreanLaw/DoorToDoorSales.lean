import KoreanLaw.Core

/-! 방문판매 등에 관한 법률 -/

namespace KoreanLaw.DoorToDoorSales

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제10호. ‘계속거래’의 정의 중 ‘1개월 이상’. -/
abbrev bound2i10 (months : Nat) : Prop :=
  months ≥ 1

/-- 제7조의2제1항. 전화권유판매업자의 통화내용 보존 의무 중 ‘3개월 이상’. -/
abbrev bound7s2p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제8조제2항. 청약철회등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제3항. 청약철회등 중 ‘3개월 이내’. -/
abbrev bound8p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조제3항. 청약철회등 중 ‘30일 이내’. -/
abbrev bound8p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제2항. 청약철회등의 효과 중 ‘100분의 40 이내’. -/
abbrev ratio9p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제11조제1항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제13조제1항제2호. 다단계판매업자의 등록 등 중 ‘3억원 이상’(원 단위). -/
abbrev amount13p1i2 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제13조제4항. 다단계판매업자의 등록 등 중 ‘10일 이내’. -/
abbrev bound13p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 다단계판매원 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조제2항제5호. 다단계판매원 중 ‘2회 이상’. -/
abbrev bound15p2i5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제17조제2항. 청약철회등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 청약철회등 중 ‘3개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제20조제3항제3호. 후원수당의 지급기준 등 중 ‘1년 미만’. -/
abbrev bound20p3i3 (years : Nat) : Prop :=
  years < 1

/-- 제23조제1항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제24조제1항. 사행적 판매원 확장행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제24조제1항제4호. 사행적 판매원 확장행위 등의 금지 중 ‘10만원 이하’(원 단위). -/
abbrev amount24p1i4 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제27조. 주소 변경 등의 공고 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제2항. 후원방문판매자의 의무 중 ‘100분의 70 이상’. -/
abbrev ratio29p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제30조제3항. 계속거래업자등의 소비자에 대한 정보제공의무 등 중 ‘2개월 이내’. -/
abbrev bound30p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제34조제1항. 금지행위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제37조제1항. 소비자피해보상보험계약등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제3항. 공제조합의 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제3항. 전화권유판매 수신거부의사 등록시스템 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 포상금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조의2제1항. 포상금의 환수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의2제1항. 포상금의 환수 등 중 ‘30일 이내’. -/
abbrev bound44s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조제2항. 위반행위의 시정권고 중 ‘10일 이내’. -/
abbrev bound48p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제49조제1항. 시정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제2항. 시정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제4항. 시정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제4항. 시정조치 등 중 ‘1년 이내’. -/
abbrev bound49p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제4항제1호. 시정조치 등 중 ‘2회 이상’. -/
abbrev bound49p4i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제50조의2제3항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems50s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제50조의3제2항. 동의의결 절차 중 ‘30일 이상’. -/
abbrev bound50s3p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제50조의4제1항. 동의의결의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의5제1항. 이행강제금 중 ‘200만원 이하’(원 단위). -/
abbrev amount50s5p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제58조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제58조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound58p1n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제58조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제59조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound59p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제59조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound59p1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제59조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제60조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제60조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제60조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound60p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제60조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제60조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount60p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제61조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound61p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제61조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제62조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제62조. 벌칙 중 ‘1년 이하’. -/
abbrev bound62 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제63조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제64조. 벌칙 중 ‘2년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제65조제1항. 양벌규정 등 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare65p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제66조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제66조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount66p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제66조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount66p1n3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제66조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount66p1n4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제66조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p3 (item1 item2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제66조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount66p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제66조제3항제3호의2. 과태료 중 ‘3개월 이상’. -/
abbrev bound66p3i3s2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제66조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount66p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.DoorToDoorSales
