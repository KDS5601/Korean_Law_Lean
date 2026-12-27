import KoreanLaw.Core

/-! 남녀고용평등과 일ㆍ가정 양립 지원에 관한 법률 -/

namespace KoreanLaw.EqualEmployment

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조의2제1항. 기본계획 수립 중 ‘5년마다’. -/
abbrev cycle6s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조의2제2항. 기본계획 수립 중 각 호의 결합(모두). -/
abbrev allItems6s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제13조제1항. 직장 내 성희롱 예방 교육 등 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조의2제3항. 성희롱 예방 교육의 위탁 중 ‘1명 이상’. -/
abbrev bound13s2p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제13조의2제5항. 성희롱 예방 교육의 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의2제5항제2호. 성희롱 예방 교육의 위탁 중 ‘3개월 이상’. -/
abbrev bound13s2p5i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제14조제6항. 직장 내 성희롱 발생 시 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제17조의3제1항. 적극적 고용개선조치 시행계획의 수립ㆍ제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의3제1항. 난임치료휴가 중 ‘6일 이내’. -/
abbrev bound18s3p1 (days : Nat) : Prop :=
  days ≤ 6

/-- 제18조의4제3항. 배우자 유산ㆍ사산휴가 중 ‘20일 이내’. -/
abbrev bound18s4p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제19조제1항. 육아휴직 중 ‘8세 이하’. -/
abbrev bound19p1 (age : Nat) : Prop :=
  age ≤ 8

/-- 제19조제2항. 육아휴직 중 ‘1년 이내’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제2항. 육아휴직 중 ‘6개월 이내’. -/
abbrev bound19p2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제2항제1호. 육아휴직 중 ‘3개월 이상’. -/
abbrev bound19p2i1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제19조제6항. 육아휴직 중 ‘8세 이하’. -/
abbrev bound19p6 (age : Nat) : Prop :=
  age ≤ 8

/-- 제19조의2제1항. 육아기 근로시간 단축 중 ‘12세 이하’. -/
abbrev bound19s2p1 (age : Nat) : Prop :=
  age ≤ 12

/-- 제19조의2제3항. 육아기 근로시간 단축 중 ‘15시간 이상’. -/
abbrev bound19s2p3 (hours : Nat) : Prop :=
  hours ≥ 15

/-- 제19조의2제4항. 육아기 근로시간 단축 중 ‘1년 이내’. -/
abbrev bound19s2p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조의3제3항. 육아기 근로시간 단축 중 근로조건 등 중 ‘12시간 이내’. -/
abbrev bound19s3p3 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제19조의4제2항. 육아휴직과 육아기 근로시간 단축의 사용형태 중 ‘1개월 이상’. -/
abbrev bound19s4p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제19조의5제1항. 육아지원을 위한 그 밖의 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조의5제1항. 육아지원을 위한 그 밖의 조치 중 ‘8세 이하’. -/
abbrev bound19s5p1 (age : Nat) : Prop :=
  age ≤ 8

/-- 제22조의2제3항. 근로자의 가족 돌봄 등을 위한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의2제4항제1호. 근로자의 가족 돌봄 등을 위한 지원 중 ‘30일 이상’. -/
abbrev bound22s2p4i1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제22조의2제5항. 근로자의 가족 돌봄 등을 위한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의3제1항. 가족돌봄 등을 위한 근로시간 단축 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조의3제3항. 가족돌봄 등을 위한 근로시간 단축 중 ‘15시간 이상’. -/
abbrev bound22s3p3 (hours : Nat) : Prop :=
  hours ≥ 15

/-- 제22조의3제4항. 가족돌봄 등을 위한 근로시간 단축 중 ‘1년 이내’. -/
abbrev bound22s3p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조의4제3항. 가족돌봄 등을 위한 근로시간 단축 중 근로조건 등 중 ‘12시간 이내’. -/
abbrev bound22s4p3 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제26조제1항. 차별적 처우등의 시정신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 조정ㆍ중재 중 ‘14일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제28조제4항. 조정ㆍ중재 중 ‘60일 이내’. -/
abbrev bound28p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제29조의3제1항. 시정명령 등의 확정 중 ‘10일 이내’. -/
abbrev bound29s3p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제29조의3제2항. 시정명령 등의 확정 중 ‘15일 이내’. -/
abbrev bound29s3p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제29조의7. 차별적 처우등의 시정신청 등으로 인한 불리한 처우의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의2제1항. 자료 제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation31s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조제2항. 경비보조 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조의2. 규제의 재검토 중 ‘5년마다’. -/
abbrev cycle36s2 (years : Nat) : Prop :=
  years = 5

/-- 제37조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound37p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제37조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item2s2 item2s3 item2s4 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제37조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound37p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제37조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제37조제4항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount37p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제38조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제39조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제39조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1s2 item1s3 item1s4 item1s5 item1s6 item1s7 item2 item3 item3s2 item3s3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item1s7 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제39조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount39p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제39조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p4 (item1s2 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제39조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount39p4 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.EqualEmployment
