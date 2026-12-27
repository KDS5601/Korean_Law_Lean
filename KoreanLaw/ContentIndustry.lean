import KoreanLaw.Core

/-! 콘텐츠산업 진흥법 -/

namespace KoreanLaw.ContentIndustry

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제3항. 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제1항. 시행계획 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 콘텐츠산업진흥위원회 중 ‘20명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제20조의2제4항. 콘텐츠공제조합의 설립 중 ‘3개월 이내’. -/
abbrev bound20s2p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제20조의9제1항. 공제조합의 지분취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제4항. 콘텐츠 거래사실 인증사업의 추진 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제4항. 콘텐츠 거래사실 인증사업의 추진 중 ‘6개월 이내’. -/
abbrev bound21p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제4항제2호. 콘텐츠 거래사실 인증사업의 추진 중 ‘1년 이상’. -/
abbrev bound21p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조제3항. 콘텐츠제공서비스의 품질인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제3항. 콘텐츠제공서비스의 품질인증 중 ‘6개월 이내’. -/
abbrev bound22p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제3항제2호. 콘텐츠제공서비스의 품질인증 중 ‘1년 이상’. -/
abbrev bound22p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조의2제1항. 분쟁조정위원회의 구성 중 ‘10명 이상 50명 이하’. -/
abbrev bound29s2p1 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 50

/-- 제29조의2제2항. 분쟁조정위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조의3. 위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의4제1항. 조정부 중 ‘5명 이하’. -/
abbrev bound29s4p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제29조의4제3항. 조정부 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes29s4p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제30조제2항. 분쟁의 조정 중 ‘60일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제30조제4항. 분쟁의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 위원의 제척ㆍ기피 및 회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 조정의 효력 중 ‘5일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제33조의3제1항. 직권조정결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의3제1항제2호. 직권조정결정 중 ‘1천만원 미만’(원 단위). -/
abbrev amount33s3p1i2 (won : Nat) : Prop :=
  won < 10000000

/-- 제33조의3제3항. 직권조정결정 중 ‘14일 이내’. -/
abbrev bound33s3p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제33조의4제2항. 분쟁조정의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조의4제2항. 분쟁조정의 특례 중 ‘60일 이내’. -/
abbrev bound33s4p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제33조의4제7항. 분쟁조정의 특례 중 ‘30일 이내’. -/
abbrev bound33s4p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조. 벌칙 중 ‘1년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.ContentIndustry
