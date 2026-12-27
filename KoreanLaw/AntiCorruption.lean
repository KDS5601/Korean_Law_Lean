import KoreanLaw.Core

/-! 부패방지 및 국민권익위원회의 설치와 운영에 관한 법률 -/

namespace KoreanLaw.AntiCorruption

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조제2항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제2항제1호. 위원회의 구성 중 ‘8년 이상’. -/
abbrev bound13p2i1 (years : Nat) : Prop :=
  years ≥ 8

/-- 제13조제2항제2호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound13p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제13조제2항제4호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound13p2i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제13조제2항제5호. 위원회의 구성 중 ‘4년 이상’. -/
abbrev bound13p2i5 (years : Nat) : Prop :=
  years ≥ 4

/-- 제15조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제3항. 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제4항. 직무상 독립과 신분보장 중 ‘3분의 2 이상’. -/
abbrev ratio16p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제18조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 위원회의 의결 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes19p1 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제20조제1항. 소위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조제1항. 운영상황의 보고 및 공표 등 중 ‘매년’의 주기. -/
abbrev annual26p1 (years : Nat) : Prop :=
  years = 1

/-- 제29조제2항. 의견청취 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제1항. 시민고충처리위원회 위원의 자격요건 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제1항제4호. 시민고충처리위원회 위원의 자격요건 등 중 ‘5년 이상’. -/
abbrev bound33p1i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제33조제3항. 시민고충처리위원회 위원의 자격요건 등 중 ‘30일 이내’. -/
abbrev bound33p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조제1항. 운영상황의 보고 및 공표 등 중 ‘매년’의 주기. -/
abbrev annual37p1 (years : Nat) : Prop :=
  years = 1

/-- 제39조제3항. 고충민원의 신청 및 접수 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제1항. 고충민원의 이송 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제50조제1항. 처리결과의 통보 등 중 ‘30일 이내’. -/
abbrev bound50p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제54조제1항. 권익위원회 상호간의 관계 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation54p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제59조제3항제3호. 신고내용의 확인 및 이첩 등 중 ‘2회 이상’. -/
abbrev bound59p3i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제59조제8항. 신고내용의 확인 및 이첩 등 중 ‘60일 이내’. -/
abbrev bound59p8 (days : Nat) : Prop :=
  days ≤ 60

/-- 제59조제8항. 신고내용의 확인 및 이첩 등 중 ‘30일 이내’. -/
abbrev bound59p8n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제60조제1항. 조사결과의 처리 중 ‘60일 이내’. -/
abbrev bound60p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제60조제2항. 조사결과의 처리 중 ‘10일 이내’. -/
abbrev bound60p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제60조제5항. 조사결과의 처리 중 ‘30일 이내’. -/
abbrev bound60p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제60조제6항. 조사결과의 처리 중 ‘7일 이내’. -/
abbrev bound60p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제62조의2제2항. 신분보장 등의 조치 신청 등 중 ‘1년 이내’. -/
abbrev bound62s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조의2제2항. 신분보장 등의 조치 신청 등 중 ‘1년 이내’. -/
abbrev bound62s2p2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조의2제3항. 신분보장 등의 조치 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제62조의2제4항. 신분보장 등의 조치 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제62조의3제1항. 신분보장 등의 조치 결정 등 중 ‘30일 이내’. -/
abbrev bound62s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제62조의3제2항. 신분보장 등의 조치 결정 등 중 ‘30일 이내’. -/
abbrev bound62s3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제62조의4제1항. 행정소송의 제기 등 중 ‘30일 이내’. -/
abbrev bound62s4p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제62조의5제1항. 불이익조치 절차의 일시정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조의5제1항. 불이익조치 절차의 일시정지 중 ‘45일 이내’. -/
abbrev bound62s5p1 (days : Nat) : Prop :=
  days ≤ 45

/-- 제62조의6제1항. 이행강제금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62s6p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제64조제3항. 신고자의 비밀보장 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation64p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제68조제3항. 포상 및 보상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제68조제6항. 포상 및 보상 등 중 ‘3년 이내’. -/
abbrev bound68p6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제68조의2제2항. 자료요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation68s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제70조제1항. 보상금의 지급결정 등 중 ‘90일 이내’. -/
abbrev bound70p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제70조의2제1항. 보상금 등의 상환 및 환수 중 ‘3개월 이내’. -/
abbrev bound70s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제70조의2제2항. 보상금 등의 상환 및 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem70s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제72조제1항. 감사청구권 중 ‘18세 이상’. -/
abbrev bound72p1 (age : Nat) : Prop :=
  age ≥ 18

/-- 제74조제2항. 감사실시의 결정 중 ‘30일 이내’. -/
abbrev bound74p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제74조제3항. 감사실시의 결정 중 ‘10일 이내’. -/
abbrev bound74p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제75조제1항. 감사청구에 의한 감사 중 ‘60일 이내’. -/
abbrev bound75p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제75조제2항. 감사청구에 의한 감사 중 ‘10일 이내’. -/
abbrev bound75p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제82조제1항. 비위면직자 등의 취업제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조제1항제2호. 비위면직자 등의 취업제한 중 ‘300만원 이상’(원 단위). -/
abbrev amount82p1i2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제87조. 업무상 비밀누설죄 중 ‘5년 이하’. -/
abbrev bound87 (years : Nat) : Prop :=
  years ≤ 5

/-- 제87조. 업무상 비밀누설죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount87 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제88조. 인적사항 공개 등 금지 위반의 죄 중 ‘5년 이하’. -/
abbrev bound88 (years : Nat) : Prop :=
  years ≤ 5

/-- 제88조. 인적사항 공개 등 금지 위반의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount88 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제88조의2. 자료ㆍ정보의 목적 외 사용 등 금지 위반의 죄 중 ‘2년 이하’. -/
abbrev bound88s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제88조의2. 자료ㆍ정보의 목적 외 사용 등 금지 위반의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount88s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제89조. 비위면직자등의 취업제한 위반의 죄 중 ‘2년 이하’. -/
abbrev bound89 (years : Nat) : Prop :=
  years ≤ 2

/-- 제89조. 비위면직자등의 취업제한 위반의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount89 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제90조제1항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제90조제1항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 ‘3년 이하’. -/
abbrev bound90p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제90조제1항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount90p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제90조제2항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제90조제2항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 ‘2년 이하’. -/
abbrev bound90p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제90조제2항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount90p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제90조제3항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 ‘1년 이하’. -/
abbrev bound90p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제90조제3항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount90p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제91조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount91p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제91조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount91p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제91조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제91조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount91p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AntiCorruption
