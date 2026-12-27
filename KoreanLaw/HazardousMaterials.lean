import KoreanLaw.Core

/-! 위험물안전관리법 -/

namespace KoreanLaw.HazardousMaterials

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 위험물의 저장 및 취급의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제2항제1호. 위험물의 저장 및 취급의 제한 중 ‘90일 이내’. -/
abbrev bound5p2i1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제6조제3항. 위험물시설의 설치 및 변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제3항제2호. 위험물시설의 설치 및 변경 등 중 ‘20배 이하’. -/
abbrev bound6p3i2 (multiple : Nat) : Prop :=
  multiple ≤ 20

/-- 제10조제3항. 제조소등 설치자의 지위승계 중 ‘30일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조. 제조소등의 폐지 중 ‘14일 이내’. -/
abbrev bound11 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조의2제1항. 제조소등의 사용 중지 등 중 ‘3개월 이상’. -/
abbrev bound11s2p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제12조. 제조소등 설치허가의 취소와 사용정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제13조제1항. 과징금처분 중 ‘2억원 이하’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제15조제2항. 위험물안전관리자 중 ‘30일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제3항. 위험물안전관리자 중 ‘14일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제16조제3항. 탱크시험자의 등록 등 중 ‘30일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제4항. 탱크시험자의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제5항. 탱크시험자의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제2항. 정기점검 및 정기검사 중 ‘30일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제20조제2항. 위험물의 운반 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제33조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제33조제2항. 벌칙 중 ‘3년 이상’. -/
abbrev bound33p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제33조제2항. 벌칙 중 ‘5년 이상’. -/
abbrev bound33p2n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제34조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제34조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제34조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제34조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제34조의2. 벌칙 중 ‘5년 이하’. -/
abbrev bound34s2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제34조의2. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount34s2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제34조의3. 벌칙 중 ‘3년 이하’. -/
abbrev bound34s3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조의3. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34s3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제35조. 벌칙 중 ‘1년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제37조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 item4s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6

/-- 제37조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조제1항. 양벌규정 중 ‘5천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제38조제1항. 양벌규정 중 ‘1억원 이하’(원 단위). -/
abbrev amount38p1n2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제38조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제38조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제39조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item5s2 item6 item6s2 item7 item7s2 item7s3 item7s4 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item7s4 ∨ item8 ∨ item9

/-- 제39조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제39조제6항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount39p6 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.HazardousMaterials
