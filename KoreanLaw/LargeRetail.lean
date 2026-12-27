import KoreanLaw.Core

/-! 대규모유통업에서의 거래 공정화에 관한 법률 -/

namespace KoreanLaw.LargeRetail

/-- 제2조. 제1호의 대규모유통업자 요건. 직전 사업연도 환산 매출액(원)과 소매점 바닥면적 합계(㎡). -/
abbrev largeRetailer (sellsFromMultipleSuppliers : Prop) (annualSales floorArea : Nat) : Prop :=
  sellsFromMultipleSuppliers ∧ (100000000000 ≤ annualSales ∨ 3000 * 100 ≤ 95 * floorArea)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2. 대규모유통업자의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem2s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제1항. 적용제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제5항. 서면의 교부 및 서류의 보존 등 중 ‘15일 이내’. -/
abbrev bound6p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제8조제1항. 상품판매대금 등의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 상품판매대금 등의 지급 중 ‘40일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 40

/-- 제8조제2항. 상품판매대금 등의 지급 중 ‘60일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제8조제3항. 상품판매대금 등의 지급 중 ‘100분의 40 이내’. -/
abbrev ratio8p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제14조제1항. 경영정보 제공 요구 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 매장 설비비용의 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조. 매장 설비비용의 보상 중 ‘1년 미만’. -/
abbrev bound16 (years : Nat) : Prop :=
  years < 1

/-- 제17조. 불이익 제공행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제18조. 보복조치의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제4항. 분쟁조정협의회의 설치 및 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제6항. 조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제4항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제5항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제6항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의3제1항. 포상금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의3제3항. 포상금의 환수 중 ‘30일 이내’. -/
abbrev bound29s3p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제33조제2항. 시정권고 중 ‘10일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제34조의2제3항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems34s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제34조의4제1항. 이행강제금 중 ‘200만원 이하’(원 단위). -/
abbrev amount34s4p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제37조제4항. 관계 행정기관의 장의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation37p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제39조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound39p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조제3항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount39p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제40조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare40 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제41조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제41조제1항. 과태료 중 ‘2억원 이하’(원 단위). -/
abbrev amount41p1n2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제41조제2항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p2n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조제3항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p3n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount41p3n3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제41조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조제5항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount41p5 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.LargeRetail
