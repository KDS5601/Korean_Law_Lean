import KoreanLaw.Core

/-! 하도급거래 공정화에 관한 법률 -/

namespace KoreanLaw.Subcontracting

/-- 제13조제2항. 목적물등의 수령일을 0일로 한 지급기일.
기일이 없으면 수령일, 60일 초과 약정은 제1항 단서에 해당하지 않는 한 60일로 본다. -/
def dueDay (agreed : Option Nat) (exceptionApplies : Bool) : Nat :=
  match agreed with
  | none => 0
  | some days => if exceptionApplies then days else min days 60

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제2조제6항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제2조제9항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p9 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제2조제12항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p12 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제2조제13항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p13 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제2조제14항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p14 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제2조제16항. ‘주요 원재료’의 정의 중 ‘100분의 10 이상’. -/
abbrev ratio2p16 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제2조제17항. ‘주요 에너지’의 정의 중 ‘100분의 10 이상’. -/
abbrev ratio2p17 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제2조제18항. ‘하도급대금 연동’의 정의 중 ‘100분의 10 이내’. -/
abbrev ratio2p18 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제3조제4항. 서면의 발급 및 서류의 보존 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조제4항제2호. 서면의 발급 및 서류의 보존 중 ‘90일 이내’. -/
abbrev bound3p4i2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제3조제4항제3호. 서면의 발급 및 서류의 보존 중 ‘1억 원 이하’(원 단위). -/
abbrev amount3p4i3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제3조제9항. 서면의 발급 및 서류의 보존 중 ‘15일 이내’. -/
abbrev bound3p9 (days : Nat) : Prop :=
  days ≤ 15

/-- 제3조의2제4항. 표준하도급계약서의 제정ㆍ개정 및 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조의4제2항. 부당한 특약의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조의7제4항. 하도급대금 연동 확산 지원본부의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조의7제4항. 하도급대금 연동 확산 지원본부의 지정 등 중 ‘6개월 이내’. -/
abbrev bound3s7p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제3조의7제4항제3호. 하도급대금 연동 확산 지원본부의 지정 등 중 ‘1개월 이상’. -/
abbrev bound3s7p4i3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제4조제2항. 부당한 하도급대금의 결정 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제6조제1항. 선급금의 지급 중 ‘15일 이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제6조제2항. 선급금의 지급 중 ‘100분의 40 이내’. -/
abbrev ratio6p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제7조제1항. 내국신용장의 개설 중 ‘15일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제7조제1항. 내국신용장의 개설 중 ‘15일 이내’. -/
abbrev bound7p1n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제7조제2항. 내국신용장의 개설 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제8조제1항. 부당한 위탁취소의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제2항. 검사의 기준ㆍ방법 및 시기 중 ‘10일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제2항. 부당반품의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제2항. 감액금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제11조제4항. 감액금지 중 ‘100분의 40 이내’. -/
abbrev ratio11p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제12조. 물품구매대금 등의 부당결제 청구의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의3제4항. 기술자료 제공 요구 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 하도급대금의 지급 등 중 ‘1회 이상’. -/
abbrev bound13p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제13조제1항. 하도급대금의 지급 등 중 ‘60일 이내’. -/
abbrev bound13p1n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제6항. 하도급대금의 지급 등 중 ‘60일 이내’. -/
abbrev bound13p6 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제7항. 하도급대금의 지급 등 중 ‘60일 이내’. -/
abbrev bound13p7 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제7항. 하도급대금의 지급 등 중 ‘60일 이내’. -/
abbrev bound13p7n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제8항. 하도급대금의 지급 등 중 ‘100분의 40 이내’. -/
abbrev ratio13p8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제13조제9항. 하도급대금의 지급 등 중 ‘100분의 40 이내’. -/
abbrev ratio13p9 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제13조제11항. 하도급대금의 지급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p11 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제1항. 건설하도급 계약이행 및 대금지급 보증 중 ‘30일 이내’. -/
abbrev bound13s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의2제1항. 건설하도급 계약이행 및 대금지급 보증 중 ‘1천만원 이하’(원 단위). -/
abbrev amount13s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제13조의2제1항제1호. 건설하도급 계약이행 및 대금지급 보증 중 ‘4개월 이하’. -/
abbrev bound13s2p1i1 (months : Nat) : Prop :=
  months ≤ 4

/-- 제13조의2제1항제2호. 건설하도급 계약이행 및 대금지급 보증 중 ‘2개월 이내’. -/
abbrev bound13s2p1i2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제13조의2제2항. 건설하도급 계약이행 및 대금지급 보증 중 ‘30일 이내’. -/
abbrev bound13s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의2제3항. 건설하도급 계약이행 및 대금지급 보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제3항. 건설하도급 계약이행 및 대금지급 보증 중 ‘30일 이내’. -/
abbrev bound13s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의2제4항. 건설하도급 계약이행 및 대금지급 보증 중 ‘30일 이내’. -/
abbrev bound13s2p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의2제5항. 건설하도급 계약이행 및 대금지급 보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조의2제6항. 건설하도급 계약이행 및 대금지급 보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조의2제6항. 건설하도급 계약이행 및 대금지급 보증 중 ‘30일 이내’. -/
abbrev bound13s2p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조의2제6항제4호. 건설하도급 계약이행 및 대금지급 보증 중 ‘2회 이상’. -/
abbrev bound13s2p6i4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제14조제1항. 하도급대금의 직접 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 관세 등 환급액의 지급 중 ‘15일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제15조제2항. 관세 등 환급액의 지급 중 ‘60일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제15조제3항. 관세 등 환급액의 지급 중 ‘100분의 40 이내’. -/
abbrev ratio15p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제16조제2항. 설계변경 등에 따른 하도급대금의 조정 중 ‘15일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제16조제3항. 설계변경 등에 따른 하도급대금의 조정 중 ‘30일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조의2제1항. 공급원가 등의 변동에 따른 하도급대금의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의2제3항. 공급원가 등의 변동에 따른 하도급대금의 조정 중 ‘20일 이내’. -/
abbrev bound16s2p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제16조의2제5항. 공급원가 등의 변동에 따른 하도급대금의 조정 중 ‘15일 이내’. -/
abbrev bound16s2p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제16조의2제11항. 공급원가 등의 변동에 따른 하도급대금의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 부당한 경영간섭의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조. 보복조치의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제22조제7항. 위반행위의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제7항. 위반행위의 신고 등 중 ‘30일 이내’. -/
abbrev bound22p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제1항. 조사대상 거래의 제한 중 ‘3년 이내’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제3항. 하도급분쟁조정협의회의 설치 및 구성 등 중 ‘9명 이내’. -/
abbrev bound24p3 (people : Nat) : Prop :=
  people ≤ 9

/-- 제24조제7항. 하도급분쟁조정협의회의 설치 및 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의2제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의3제3항. 협의회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes24s3p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제24조의4제1항. 분쟁조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의4제5항. 분쟁조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조의5제3항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의5제4항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s5p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의9제3항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems24s9p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제24조의11제1항. 이행강제금 중 ‘200만원 이하’(원 단위). -/
abbrev amount24s11p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제25조의3제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조의3제2항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조의4제1항. 상습법위반사업자 명단공표 중 ‘3회 이상’. -/
abbrev bound25s4p1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제25조의5제2항. 시정권고 중 ‘10일 이내’. -/
abbrev bound25s5p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제29조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제2항. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제30조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조의2제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의2제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount30s2p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제30조의2제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30s2p1n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조의2제2항. 과태료 중 ‘2억원 이하’(원 단위). -/
abbrev amount30s2p2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제30조의2제2항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30s2p2n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조의2제3항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30s2p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조의2제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30s2p3n2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제30조의2제4항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30s2p4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조의2제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2제5항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30s2p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조의2제6항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30s2p6 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제30조의2제7항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount30s2p7 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제35조제2항제1호. 손해배상 책임 중 ‘3배 이내’. -/
abbrev bound35p2i1 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제35조제2항제2호. 손해배상 책임 중 ‘5배 이내’. -/
abbrev bound35p2i2 (multiple : Nat) : Prop :=
  multiple ≤ 5

end KoreanLaw.Subcontracting
