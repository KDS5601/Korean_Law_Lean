import KoreanLaw.Core

/-! 금융소비자 보호에 관한 법률 -/

namespace KoreanLaw.FinancialConsumers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제2항. 금융상품판매업자등의 등록 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제12조제3항. 금융상품판매업자등의 등록 중 각 호의 결합(모두). -/
abbrev allItems12p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제20조제1항. 불공정영업행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조. 부당권유행위 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제22조제3항. 금융상품등에 관한 광고 관련 준수사항 중 각 호의 결합(모두). -/
abbrev allItems22p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제25조제1항. 금융상품판매대리ㆍ중개업자의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제5항. 금융상품자문업자의 영업행위준칙 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제4항. 자료의 기록 및 유지ㆍ관리 등 중 ‘10일 이내’. -/
abbrev bound28p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제28조제5항. 자료의 기록 및 유지ㆍ관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제4항. 금융교육 중 ‘3년마다’. -/
abbrev cycle30p4 (years : Nat) : Prop :=
  years = 3

/-- 제31조제3항. 금융교육협의회 중 ‘25명 이내’. -/
abbrev bound31p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제34조제1항. 조정위원회의 구성 중 ‘35명 이내’. -/
abbrev bound34p1 (people : Nat) : Prop :=
  people ≤ 35

/-- 제34조제3항. 조정위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조제3항제2호. 조정위원회의 구성 중 ‘15년 이상’. -/
abbrev bound34p3i2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제34조제3항제3호. 조정위원회의 구성 중 ‘15년 이상’. -/
abbrev bound34p3i3 (years : Nat) : Prop :=
  years ≥ 15

/-- 제35조. 조정위원회 위원의 지명철회ㆍ위촉해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제36조제4항. 분쟁의 조정 중 ‘30일 이내’. -/
abbrev bound36p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제5항. 분쟁의 조정 중 ‘60일 이내’. -/
abbrev bound36p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제36조제7항. 분쟁의 조정 중 ‘20일 이내’. -/
abbrev bound36p7 (days : Nat) : Prop :=
  days ≤ 20

/-- 제37조제1항. 조정위원회의 회의 중 ‘6명 이상 10명 이하’. -/
abbrev bound37p1 (people : Nat) : Prop :=
  people ≥ 6 ∧ people ≤ 10

/-- 제38조제1항. 위원의 제척ㆍ기피 및 회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제1항제3호. 위원의 제척ㆍ기피 및 회피 중 ‘5년 이내’. -/
abbrev bound38p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제40조제2항. 시효의 중단 중 ‘1개월 이내’. -/
abbrev bound40p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제40조제3항. 시효의 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제2호. 소액분쟁사건에 관한 특례 중 ‘2천만원 이내’(원 단위). -/
abbrev amount42i2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제46조제3항. 청약의 철회 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제1항. 위법계약의 해지 중 ‘5년 이내’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조제1항. 위법계약의 해지 중 ‘10일 이내’. -/
abbrev bound47p1n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제48조제3항. 금융상품판매업자등에 대한 감독 중 ‘1개월 이내’. -/
abbrev bound48p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제51조제1항. 금융상품판매업자등에 대한 처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조제2항. 금융상품판매업자등에 대한 처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제52조제1항. 금융상품판매업자등의 임직원에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제52조제2항. 금융상품판매업자등의 임직원에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound55p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제55조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound55p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제57조제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제1항. 과징금 중 ‘100분의 50 이내’. -/
abbrev ratio57p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제57조제2항. 과징금 중 ‘100분의 50 이내’. -/
abbrev ratio57p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제59조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound59p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제59조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound59p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제60조제3항. 과징금의 납부기한 연기 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제64조. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제67조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조. 벌칙 중 ‘5년 이하’. -/
abbrev bound67 (years : Nat) : Prop :=
  years ≤ 5

/-- 제67조. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount67 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제67조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제69조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제69조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount69p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제69조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제69조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount69p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제69조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제69조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount69p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제69조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount69p4 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.FinancialConsumers
