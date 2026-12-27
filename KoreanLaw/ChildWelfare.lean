import KoreanLaw.Core

/-! 아동복지법 -/

namespace KoreanLaw.ChildWelfare

/-- 제3조. 제1호의 아동 연령 기준. -/
abbrev child (age : Nat) : Prop :=
  age < 18

/-- 제5조제2항. 보호자의 신체적ㆍ정신적 고통 부과 금지. -/
abbrev guardianDuty (physicalPain mentalPain : Prop) : Prop :=
  ¬physicalPain ∧ ¬mentalPain

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1호. ‘아동’의 정의 중 ‘18세 미만’. -/
abbrev bound3i1 (age : Nat) : Prop :=
  age < 18

/-- 제6조. 어린이날 및 어린이주간 중 ‘매년’의 주기. -/
abbrev annual6 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 아동정책기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 아동정책기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제1항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 계획수립의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제3항. 아동정책조정위원회 중 ‘25명 이내’. -/
abbrev bound10p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제10조제3항제2호. 아동정책조정위원회 중 ‘15명 이내’. -/
abbrev bound10p3i2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제11조제1항. 아동종합실태조사 중 ‘3년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 3

/-- 제11조제2항. 아동종합실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제6항. 보호조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제6항제1호. 보호조치 중 ‘2회 이상’. -/
abbrev bound15p6i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제15조제10항. 보호조치 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p10 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의2제2항. 아동통합정보시스템의 구축ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제15조의3제1항. 보호대상아동의 양육상황 점검 중 ‘매년’의 주기. -/
abbrev annual15s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조의4제1항제2호. 아동보호 사각지대 발굴 및 실태조사 중 ‘6세 미만’. -/
abbrev bound15s4p1i2 (age : Nat) : Prop :=
  age < 6

/-- 제16조의3제3항. 보호기간의 연장 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의4제1항. 재보호조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제18조제1항. 친권상실 선고의 청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 아동의 후견인의 선임 청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의3제1항. 피해아동 등에 대한 신분조회 등 조치 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s3p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제1항. 아동학대예방의 날 중 ‘매년’의 주기. -/
abbrev annual23p1 (years : Nat) : Prop :=
  years = 1

/-- 제26조의2제1항. 아동학대 예방교육의 실시 중 ‘1회 이상’. -/
abbrev bound26s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제28조의2제3항. 아동학대정보의 관리 및 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p3 (item1 item2 item2s2 item2s3 item3 item4 item4s2 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제29조제7항. 피해아동 및 그 가족 등에 대한 지원 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조의4제1항. 취업제한명령을 선고받은 자에 대한 취업 등의 점검ㆍ확인 중 ‘1회 이상’. -/
abbrev bound29s4p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제29조의5제3항. 취업자의 해임요구 등 중 ‘1개월 이내’. -/
abbrev bound29s5p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제29조의7제3항. 아동학대 전담의료기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s7p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의9제1항. 아동학대의심사망사건의 사례 분석 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의10제1항. 아동학대의심사망사건 관련 면담 및 자료 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의10제2항. 아동학대의심사망사건 관련 면담 및 자료 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의10제2항. 아동학대의심사망사건 관련 면담 및 자료 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조의11제2항. 형사사법정보의 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제1항. 아동의 안전에 대한 교육 중 ‘매년’의 주기. -/
abbrev annual31p1 (years : Nat) : Prop :=
  years = 1

/-- 제31조제2항. 아동의 안전에 대한 교육 중 ‘매년’의 주기. -/
abbrev annual31p2 (years : Nat) : Prop :=
  years = 1

/-- 제31조제3항. 아동의 안전에 대한 교육 중 ‘매년’의 주기. -/
abbrev annual31p3 (years : Nat) : Prop :=
  years = 1

/-- 제32조제1항. 아동보호구역에서의 고정형 영상정보처리기기 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제3항. 건강한 심신의 보존 중 ‘매년’의 주기. -/
abbrev annual35p3 (years : Nat) : Prop :=
  years = 1

/-- 제38조제2항. 자립지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의2제1항. 자립지원 실태조사 중 ‘3년마다’. -/
abbrev cycle38s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제38조의2제2항. 자립지원 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation38s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조제1항. 자립지원계획의 수립 등 중 ‘15세 이상’. -/
abbrev bound39p1 (age : Nat) : Prop :=
  age ≥ 15

/-- 제39조제1항. 자립지원계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual39p1 (years : Nat) : Prop :=
  years = 1

/-- 제47조제1항. 아동보호전문기관의 성과평가 등 중 ‘3년마다’. -/
abbrev cycle47p1 (years : Nat) : Prop :=
  years = 3

/-- 제54조의2제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조의2제2항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제1항. 시설의 개선, 사업의 정지, 시설의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제56조제1항. 시설의 개선, 사업의 정지, 시설의 폐쇄 등 중 ‘6개월 이내’. -/
abbrev bound56p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제59조. 비용 보조 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 item3 item4s2 item4s3 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제61조. 보조금의 반환명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제65조의2제1항. 연차보고서 중 ‘매년’의 주기. -/
abbrev annual65s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제65조의2제2항. 연차보고서 중 각 호의 결합(모두). -/
abbrev allItems65s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제65조의2제3항. 연차보고서 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation65s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제71조제1항제1호. 벌칙 중 ‘10년 이하’. -/
abbrev bound71p1i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제71조제1항제1호의2. 벌칙 중 ‘10년 이하’. -/
abbrev bound71p1i1s2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제71조제1항제1호의2. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount71p1i1s2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제71조제1항제2호. 벌칙 중 ‘5년 이하’. -/
abbrev bound71p1i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제71조제1항제2호. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount71p1i2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제71조제1항제3호. 벌칙 중 ‘3년 이하’. -/
abbrev bound71p1i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제71조제1항제3호. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount71p1i3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제71조제1항제4호. 벌칙 중 ‘1년 이하’. -/
abbrev bound71p1i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제71조제1항제4호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount71p1i4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제71조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p2 (item1 item1s2 item1s3 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2

/-- 제71조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound71p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제71조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount71p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제71조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p3 (item1 item2 item3 item4 item5 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7

/-- 제71조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound71p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제71조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount71p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제74조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare74 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제75조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount75p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제75조제1항제2호. 과태료 중 ‘1개월 이내’. -/
abbrev bound75p1i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제75조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount75p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제75조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p3 (item1s2 item1s3 item1s4 item1s5 item2 item3 item4 : Prop) : Prop :=
  item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item2 ∨ item3 ∨ item4

/-- 제75조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount75p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ChildWelfare
