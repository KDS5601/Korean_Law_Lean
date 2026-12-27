import KoreanLaw.Core

/-! 부정경쟁방지 및 영업비밀보호에 관한 법률 -/

namespace KoreanLaw.UnfairCompetition

/-- 제2조. 제2호의 영업비밀. 영업활동에 유용한 기술상 또는 경영상 정보에 대한 요건. -/
abbrev tradeSecret (publiclyKnown independentValue managedAsSecret usefulBusinessInfo : Prop) : Prop
    :=
  ¬publiclyKnown ∧ independentValue ∧ managedAsSecret ∧ usefulBusinessInfo

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle2s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제2조의2제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems2s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제2조의3제1항. 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual2s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제2조의4제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual2s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제3조의2제3항. 자유무역협정에 따라 보호하는 지리적 표시의 사용금지 등 중 각 호의 결합(모두). -/
abbrev allItems3s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제3조의3. 오인ㆍ혼동방지청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조의2제1항. 자료열람요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 위반행위의 시정권고 등 중 ‘30일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제4항. 위반행위의 시정권고 등 중 ‘30일 이내’. -/
abbrev bound8p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의4제1항. 원본증명기관에 대한 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의4제1항. 원본증명기관에 대한 시정명령 등 중 ‘6개월 이내’. -/
abbrev bound9s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의4제3항. 원본증명기관에 대한 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s4p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조의4제3항. 원본증명기관에 대한 시정명령 등 중 ‘6개월 이내’. -/
abbrev bound9s4p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의4제3항제3호. 원본증명기관에 대한 시정명령 등 중 ‘6개월 이내’. -/
abbrev bound9s4p3i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의4제3항제3호. 원본증명기관에 대한 시정명령 등 중 ‘6개월 이상’. -/
abbrev bound9s4p3i3n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제9조의4제4항. 원본증명기관에 대한 시정명령 등 중 ‘3개월 이내’. -/
abbrev bound9s4p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조의4제5항. 원본증명기관에 대한 시정명령 등 중 ‘6개월 이내’. -/
abbrev bound9s4p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의5제1항. 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount9s5p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제14조의7제1항. 기록의 송부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 벌칙 중 ‘15년 이하’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 15

/-- 제18조제1항. 벌칙 중 ‘2배 이상 10배 이하’. -/
abbrev bound18p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 10

/-- 제18조제1항. 벌칙 중 ‘15억원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 1500000000

/-- 제18조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제18조제2항. 벌칙 중 ‘2배 이상 10배 이하’. -/
abbrev bound18p2n2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 10

/-- 제18조제2항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제18조제3항. 벌칙 중 ‘10년 이하’. -/
abbrev bound18p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제18조제3항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount18p3 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제18조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound18p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount18p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제18조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound18p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조의3제1항. 예비ㆍ음모 중 ‘3년 이하’. -/
abbrev bound18s3p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조의3제1항. 예비ㆍ음모 중 ‘3천만원 이하’(원 단위). -/
abbrev amount18s3p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제18조의3제2항. 예비ㆍ음모 중 ‘2년 이하’. -/
abbrev bound18s3p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조의3제2항. 예비ㆍ음모 중 ‘2천만원 이하’(원 단위). -/
abbrev amount18s3p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제18조의4제1항. 비밀유지명령 위반죄 중 ‘5년 이하’. -/
abbrev bound18s4p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조의4제1항. 비밀유지명령 위반죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount18s4p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제19조. 양벌규정 중 ‘3배 이하’. -/
abbrev bound19 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제19조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare19 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제20조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제20조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.UnfairCompetition
