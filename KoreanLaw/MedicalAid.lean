import KoreanLaw.Core

/-! 의료급여법 -/

namespace KoreanLaw.MedicalAid

/-- 제8조제2항. 수급권자의 의료급여증ㆍ증명서 제출과 불가피한 사유의 예외. -/
abbrev documentation (naturalDisaster otherwiseUnavoidable card certificate : Prop) : Prop :=
  ¬(naturalDisaster ∨ otherwiseUnavoidable) → card ∨ certificate

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항제4호. 수급권자 중 ‘18세 미만’. -/
abbrev bound3p1i4 (age : Nat) : Prop :=
  age < 18

/-- 제6조제3항. 의료급여심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제3항. 의료급여심의위원회 중 ‘15명 이내’. -/
abbrev bound6p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제4항. 의료급여심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 의료급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 의료급여의 중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 대지급금의 독촉 등 중 ‘6개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제4항. 부당이득의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제7항. 부당이득의 징수 중 ‘10일 이상 15일 이내’. -/
abbrev bound23p7 (days : Nat) : Prop :=
  days ≥ 10 ∧ days ≤ 15

/-- 제24조. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 의료급여기관의 업무정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제3항. 의료급여기관의 업무정지 등 중 ‘1년 이내’. -/
abbrev bound28p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제1항. 과징금 등 중 ‘5배 이하’. -/
abbrev bound29p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제29조의3제1항. 위반사실의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의3제1항제2호. 위반사실의 공표 중 ‘100분의 20 이상’. -/
abbrev ratio29s3p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제30조제3항. 이의신청 등 중 ‘90일 이내’. -/
abbrev bound30p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제30조제4항. 이의신청 등 중 ‘30일 이내’. -/
abbrev bound30p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제31조제2항. 소멸시효 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조의2제2항. 자료의 제공 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation32s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조의3제1항. 포상금 및 장려금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제2항. 끝수 및 소액의 처리 중 ‘2천원 미만’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won < 2000

/-- 제35조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제35조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제35조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제35조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound35p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount35p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제35조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound35p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제37조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MedicalAid
