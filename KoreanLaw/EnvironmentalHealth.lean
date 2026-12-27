import KoreanLaw.Core

/-! 환경보건법 -/

namespace KoreanLaw.EnvironmentalHealth

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제7호. ‘어린이’의 정의 중 ‘13세 미만’. -/
abbrev bound2i7 (age : Nat) : Prop :=
  age < 13

/-- 제6조제1항. 환경보건종합계획의 수립 중 ‘10년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 10

/-- 제6조제2항. 환경보건종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제8조제2항. 계획 수립의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 위원회의 구성 및 운영 중 ‘20명 이내’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조의2제3항. 지역환경보건위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제3항. 새로운 기술 및 물질의 적용 또는 사용 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 국민환경보건 기초조사 등 중 ‘3년마다’. -/
abbrev cycle14p1 (years : Nat) : Prop :=
  years = 3

/-- 제14조제2항. 국민환경보건 기초조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제4항. 국민환경보건 기초조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제3항. 환경 관련 건강피해의 건강영향조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조의3제2항. 환경보건이용권의 발급 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조의5제1항. 전담기관 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의6제1항. 과징금 처분 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20s6p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제6항. 어린이활동공간의 위해성 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의2제5항. 검사기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제23조의2제5항. 검사기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound23s2p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조의2제5항제4호. 검사기관의 지정 등 중 ‘1년 이내’. -/
abbrev bound23s2p5i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조의2제5항제4호. 검사기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound23s2p5i4n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제23조의4제2항. 어린이활동공간 환경안심 인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의2제5항. 관련 사업자의 보고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조의2제4항. 환경보건센터의 평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 환경보건센터의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제1항. 보고와 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의3. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제31조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound31p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제31조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound31p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조제4항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound31p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조제4항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조제5항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount31p5 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제33조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제33조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount33p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.EnvironmentalHealth
