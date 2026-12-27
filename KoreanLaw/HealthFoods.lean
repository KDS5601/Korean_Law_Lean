import KoreanLaw.Core

/-! 건강기능식품에 관한 법률 -/

namespace KoreanLaw.HealthFoods

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 영업의 종류 및 시설기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제5조제3항. 영업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제5조제4항. 영업의 허가 등 중 ‘20일 이내’. -/
abbrev bound5p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제5조제4항. 영업의 허가 등 중 ‘7일 이내’. -/
abbrev bound5p4n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제6조제5항. 영업의 신고 등 중 ‘3일 이내’. -/
abbrev bound6p5 (days : Nat) : Prop :=
  days ≤ 3

/-- 제7조제2항. 품목제조신고 등 중 ‘10일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제9조제1항. 영업허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제2항. 영업허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제1항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제3항. 영업의 승계 중 ‘1개월 이내’. -/
abbrev bound11p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제12조제5항. 품질관리인 중 ‘3일 이내’. -/
abbrev bound12p5 (days : Nat) : Prop :=
  days ≤ 3

/-- 제12조의3제5항. 맞춤형건강기능식품관리사 중 ‘3일 이내’. -/
abbrev bound12s3p5 (days : Nat) : Prop :=
  days ≤ 3

/-- 제13조제1항. 교육 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제5항. 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의2제1항. 유전자변형건강기능식품 표시 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조의3제1항. 비유전자변형건강기능식품 표시 중 각 호의 결합(모두). -/
abbrev allItems17s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제20조의2제2항. 소비자등의 위생검사등 요청 중 ‘14일 이내’. -/
abbrev bound20s2p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제21조의2제1항. 원재료의 검사 확인 의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의3제1항. 검사명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제2항. 우수건강기능식품제조기준 등 중 ‘1년마다’. -/
abbrev cycle22p2 (years : Nat) : Prop :=
  years = 1

/-- 제22조의2제3항. 건강기능식품이력추적관리 등록기준 등 중 ‘1개월 이내’. -/
abbrev bound22s2p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제22조의2제5항. 건강기능식품이력추적관리 등록기준 등 중 ‘3년마다’. -/
abbrev cycle22s2p5 (years : Nat) : Prop :=
  years = 3

/-- 제22조의2제5항. 건강기능식품이력추적관리 등록기준 등 중 ‘2년마다’. -/
abbrev cycle22s2p5n2 (years : Nat) : Prop :=
  years = 2

/-- 제23조. 위해 건강기능식품 등의 판매 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제24조제2항. 기준ㆍ규격 위반 건강기능식품의 판매 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제27조제2항. 건강기능식품심의위원회 중 ‘30명 이상 80명 이하’. -/
abbrev bound27p2 (people : Nat) : Prop :=
  people ≥ 30 ∧ people ≤ 80

/-- 제27조제4항. 건강기능식품심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제1항. 영업허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item2s2 item3s2 item4 item4s2 item5 item6 item7 item8 item8s2 item9 item9s2 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11

/-- 제32조제1항. 영업허가취소 등 중 ‘6개월 이내’. -/
abbrev bound32p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제1항제10호. 영업허가취소 등 중 ‘6개월 이상’. -/
abbrev bound32p1i10 (months : Nat) : Prop :=
  months ≥ 6

/-- 제33조제1항. 품목의 제조정지 등 중 ‘6개월 이내’. -/
abbrev bound33p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제2항. 폐쇄조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 영업정지 등의 처분을 갈음하여 부과하는 과징금 처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제37조제5항. 영업정지 등의 처분을 갈음하여 부과하는 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조의2제1항. 위해 건강기능식품 등의 판매 등에 따른 과징금 부과 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37s2p1 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제37조의2제1항. 위해 건강기능식품 등의 판매 등에 따른 과징금 부과 등 중 ‘2배 이하’. -/
abbrev bound37s2p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제37조의2제1항제2호. 위해 건강기능식품 등의 판매 등에 따른 과징금 부과 등 중 ‘2개월 이상’. -/
abbrev bound37s2p1i2 (months : Nat) : Prop :=
  months ≥ 2

/-- 제37조의2제1항제3호. 위해 건강기능식품 등의 판매 등에 따른 과징금 부과 등 중 ‘2개월 이상’. -/
abbrev bound37s2p1i3 (months : Nat) : Prop :=
  months ≥ 2

/-- 제42조. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4s2 item5 item7 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4s2 ∨ item5 ∨ item7 ∨ item9

/-- 제43조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제43조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제43조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제43조제2항. 벌칙 중 ‘5년 이내’. -/
abbrev bound43p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제43조제2항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound43p2n2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제43조제3항. 벌칙 중 ‘4배 이상 10배 이하’. -/
abbrev bound43p3 (multiple : Nat) : Prop :=
  multiple ≥ 4 ∧ multiple ≤ 10

/-- 제44조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 item3s2 item5 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item5 ∨ item7 ∨ item8 ∨ item9

/-- 제44조. 벌칙 중 ‘5년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 5

/-- 제44조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 item4s2 item4s3 item5 item5s2 item5s3 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제45조. 벌칙 중 ‘3년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제46조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare46 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제47조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item2s2 item3 item4 item5 item5s2 item5s3 item5s4 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제47조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제47조제1항제8호. 과태료 중 ‘1개월 이내’. -/
abbrev bound47p1i8 (months : Nat) : Prop :=
  months ≤ 1

/-- 제47조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.HealthFoods
