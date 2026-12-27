import KoreanLaw.Core

/-! 공인노무사법 -/

namespace KoreanLaw.LaborAttorneys

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의3제1항. 시험의 일부면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조의3제1항제1호. 시험의 일부면제 중 ‘10년 이상’. -/
abbrev bound3s3p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제3조의3제1항제1호. 시험의 일부면제 중 ‘5년 이상’. -/
abbrev bound3s3p1i1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제3조의3제1항제2호. 시험의 일부면제 중 ‘15년 이상’. -/
abbrev bound3s3p1i2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제3조의3제1항제2호. 시험의 일부면제 중 ‘8년 이상’. -/
abbrev bound3s3p1i2n2 (years : Nat) : Prop :=
  years ≥ 8

/-- 제3조의3제2항. 시험의 일부면제 중 ‘10년 이상’. -/
abbrev bound3s3p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제3조의3제5항. 시험의 일부면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s3p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조의4제2항. 공인노무사자격심의ㆍ징계위원회 중 ‘15명 이내’. -/
abbrev bound3s4p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제4조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제5조제2항. 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제5항. 등록 중 ‘3개월 이내’. -/
abbrev bound5p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제5조의2제2항. 공인노무사의 교육 중 ‘1시간 이상’. -/
abbrev bound5s2p2 (hours : Nat) : Prop :=
  hours ≥ 1

/-- 제5조의2제2항. 공인노무사의 교육 중 ‘매년’의 주기. -/
abbrev annual5s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조의2제4항. 공인노무사의 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 합동사무소 중 ‘2명 이상’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제7조의3제1항. 노무법인의 사원 등 중 ‘2명 이상’. -/
abbrev bound7s3p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제7조의5제1항. 노무법인의 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조의6. 노무법인 인가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s6 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제7조의6. 노무법인 인가 취소 등 중 ‘1년 이내’. -/
abbrev bound7s6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조의6제1호. 노무법인 인가 취소 등 중 ‘3개월 이내’. -/
abbrev bound7s6i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제7조의7제3항. 노무법인의 사무소 중 ‘1명 이상’. -/
abbrev bound7s7p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제20조제1항. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제20조제1항제13호. 징계 중 ‘2회 이상’. -/
abbrev bound20p1i13 (times : Nat) : Prop :=
  times ≥ 2

/-- 제20조제1항제14호. 징계 중 ‘2회 이상’. -/
abbrev bound20p1i14 (times : Nat) : Prop :=
  times ≥ 2

/-- 제22조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의3. 규제의 재검토 중 ‘5년마다’. -/
abbrev cycle27s3 (years : Nat) : Prop :=
  years = 5

/-- 제28조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제28조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제30조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.LaborAttorneys
