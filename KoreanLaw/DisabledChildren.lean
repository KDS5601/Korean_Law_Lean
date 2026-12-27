import KoreanLaw.Core

/-! 장애아동 복지지원법 -/

namespace KoreanLaw.DisabledChildren

/-- 제12조제4항. 같은 정밀검사 비용 중 다른 법에 따른 발달장애 정밀진단 지원분의 중복 지원 배제. -/
abbrev noOverlap (coveredUnderOtherAct alsoFundedHere : Prop) : Prop :=
  coveredUnderOtherAct → ¬alsoFundedHere

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘장애아동’의 정의 중 ‘18세 미만’. -/
abbrev bound2i1 (age : Nat) : Prop :=
  age < 18

/-- 제2조제1호. ‘장애아동’의 정의 중 ‘9세 미만’. -/
abbrev bound2i1n2 (age : Nat) : Prop :=
  age < 9

/-- 제11조제1항. 장애아동 복지지원 실태조사 중 ‘3년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 3

/-- 제14조제3항. 복지지원 대상자 선정 중 ‘30일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제6항. 발달재활서비스지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조의2. 발달재활서비스 제공기관의 장과 종사자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조의2제5호. 발달재활서비스 제공기관의 장과 종사자의 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount21s2i5 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제24조의3. 장애아 돌보미의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제24조의4제1항. 장애아 돌보미의 자격 정지 및 자격 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의4제1항. 장애아 돌보미의 자격 정지 및 자격 취소 중 ‘1년 이내’. -/
abbrev bound24s4p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조의4제2항. 장애아 돌보미의 자격 정지 및 자격 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조의4제2항제5호. 장애아 돌보미의 자격 정지 및 자격 취소 중 ‘3회 이상’. -/
abbrev bound24s4p2i5 (times : Nat) : Prop :=
  times ≥ 3

/-- 제27조. 취약가정 복지지원 우선제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제27조제2호. 취약가정 복지지원 우선제공 중 ‘2명 이상’. -/
abbrev bound27i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제29조제1항. 복지지원 비용의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 복지지원 제공기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제32조제3항. 장애영유아 어린이집 중 ‘매년’의 주기. -/
abbrev annual32p3 (years : Nat) : Prop :=
  years = 1

/-- 제32조제4항. 장애영유아 어린이집 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제38조제2항. 이의신청 중 ‘90일 이내’. -/
abbrev bound38p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제38조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound38p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제39조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제39조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare40 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DisabledChildren
