import KoreanLaw.Core

/-! 출판문화산업 진흥법 -/

namespace KoreanLaw.Publishing

/-- 제22조제5항. 가격할인 10%, 할인과 경제상 이익 합계 15% 상한(원). 제6항ㆍ제7항은 별도. -/
abbrev ordinarySale (listPrice discount benefits : Nat) : Prop :=
  100 * discount ≤ 10 * listPrice ∧ 100 * (discount + benefits) ≤ 15 * listPrice

/-- 제22조제6항. 국가ㆍ지자체ㆍ공공기관ㆍ공공도서관에 판매할 때 가격할인만 허용(원). -/
abbrev publicSale (listPrice discount benefits : Nat) : Prop :=
  100 * discount ≤ 10 * listPrice ∧ benefits = 0

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조제1항. 출판문화산업 진흥계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 출판문화산업 진흥계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제11조제1항. 폐업 및 직권말소 중 ‘30일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조의2. 진흥원의 정관 중 각 호의 결합(모두). -/
abbrev allItems16s2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제16조의3제1항. 진흥원의 임원 중 ‘9명 이내’. -/
abbrev bound16s3p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제17조제2항. 간행물윤리위원회의 설치 등 중 ‘10명 이상 20명 이하’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 20

/-- 제19조제1항. 간행물의 유해성 심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제7항. 간행물 정가 표시 및 판매 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p7 (item2 item3 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item5

/-- 제22조제8항. 간행물 정가 표시 및 판매 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p8 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제1항. 불법복제간행물등의 수거ㆍ폐기 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle27s2 (years : Nat) : Prop :=
  years = 3

/-- 제27조의3. 벌칙 중 ‘2년 이하’. -/
abbrev bound27s3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조의3. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount27s3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제27조의4. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27s4 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Publishing
