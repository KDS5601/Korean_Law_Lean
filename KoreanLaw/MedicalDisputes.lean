import KoreanLaw.Core

/-! 의료사고 피해구제 및 의료분쟁 조정 등에 관한 법률 -/

namespace KoreanLaw.MedicalDisputes

/-- 제33조제1항. 조정 개시 후 90일과 제2항의 1회 연장. 연장 시 필요성 인정 및 사유ㆍ기한 통지를 포함. -/
abbrev decisionInTime (elapsed extensions extraDays : Nat) (necessary reasonAndDeadlineNotified :
    Prop) : Prop :=
  (extensions = 0 ∧ extraDays = 0 ∧ elapsed ≤ 90) ∨
    (extensions = 1 ∧ 0 < extraDays ∧ extraDays ≤ 30 ∧ necessary ∧
      reasonAndDeadlineNotified ∧ elapsed ≤ 90 + extraDays)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제1항. 임원 및 임기 중 ‘9명 이내’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제12조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 감독 중 ‘매년’의 주기. -/
abbrev annual16p2 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 조정위원회의 구성 및 운영 중 ‘100명 이상 300명 이내’. -/
abbrev bound20p1 (people : Nat) : Prop :=
  people ≥ 100 ∧ people ≤ 300

/-- 제20조제2항. 조정위원회의 구성 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제2항제1호. 조정위원회의 구성 및 운영 중 ‘2명 이상’. -/
abbrev bound20p2i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제20조제2항제2호. 조정위원회의 구성 및 운영 중 ‘2명 이상’. -/
abbrev bound20p2i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제20조제6항. 조정위원회의 구성 및 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes20p6 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제22조제2항. 조정위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제3항. 조정부 중 ‘10년 이상’. -/
abbrev bound23p3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제24조제1항. 조정위원의 제척 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제25조제2항. 의료사고감정단의 설치 중 ‘100명 이상 300명 이내’. -/
abbrev bound25p2 (people : Nat) : Prop :=
  people ≥ 100 ∧ people ≤ 300

/-- 제26조제2항. 감정부 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제2항제1호. 감정부 중 ‘2년 이상’. -/
abbrev bound26p2i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제26조제2항제1호. 감정부 중 ‘6년 이상’. -/
abbrev bound26p2i1n2 (years : Nat) : Prop :=
  years ≥ 6

/-- 제26조제2항제2호. 감정부 중 ‘4년 이상’. -/
abbrev bound26p2i2 (years : Nat) : Prop :=
  years ≥ 4

/-- 제26조제2항제3호. 감정부 중 ‘5년 이상’. -/
abbrev bound26p2i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제26조제2항제4호. 감정부 중 ‘3년 이상’. -/
abbrev bound26p2i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제26조제3항. 감정부 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제5항. 감정부 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes26p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제26조제7항제2호. 감정부 중 ‘4년 이상’. -/
abbrev bound26p7i2 (years : Nat) : Prop :=
  years ≥ 4

/-- 제26조제8항. 감정부 중 ‘1명 이상’. -/
abbrev bound26p8 (people : Nat) : Prop :=
  people ≥ 1

/-- 제26조제10항. 감정부 중 ‘1명 이상’. -/
abbrev bound26p10 (people : Nat) : Prop :=
  people ≥ 1

/-- 제27조제2항. 조정의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제3항. 조정의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제7항. 조정의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제7항제1호. 조정의 신청 중 ‘2회 이상’. -/
abbrev bound27p7i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제27조제8항. 조정의 신청 중 ‘14일 이내’. -/
abbrev bound27p8 (days : Nat) : Prop :=
  days ≤ 14

/-- 제27조제10항. 조정의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제10항. 조정의 신청 중 ‘14일 이내’. -/
abbrev bound27p10 (days : Nat) : Prop :=
  days ≤ 14

/-- 제27조제11항. 조정의 신청 중 ‘7일 이내’. -/
abbrev bound27p11 (days : Nat) : Prop :=
  days ≤ 7

/-- 제29조제1항. 감정서 중 ‘60일 이내’. -/
abbrev bound29p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제33조제1항. 조정결정 중 ‘90일 이내’. -/
abbrev bound33p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제33조의2제1항. 간이조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조의3. 조정을 하지 아니하는 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 조정결과의 통지 중 ‘7일 이내’. -/
abbrev bound36p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제36조제2항. 조정결과의 통지 중 ‘15일 이내’. -/
abbrev bound36p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제36조제2항. 조정결과의 통지 중 ‘15일 이내’. -/
abbrev bound36p2n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제36조제5항. 조정결과의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제1항. 시효의 중단 중 ‘1개월 이내’. -/
abbrev bound42p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제42조제2항. 시효의 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조의2. 처리기한의 불산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제1항. 손해배상금 대불 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제2항. 자료의 제공 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제53조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound53p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제53조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제54조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제54조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제54조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.MedicalDisputes
