import KoreanLaw.Core

/-! 감염병의 예방 및 관리에 관한 법률 -/

namespace KoreanLaw.InfectiousDiseases

/-- 제27조제1항. 필수ㆍ임시 예방접종 후 본인이나 법정대리인에 대한 증명서 발급 의무. -/
abbrev certificate (mandatory temporary issuedToRecipient issuedToRepresentative : Prop) : Prop :=
  mandatory ∨ temporary → issuedToRecipient ∨ issuedToRepresentative

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제3호. ‘제2급감염병’의 정의 중 ‘24시간 이내’. -/
abbrev bound2i3 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제2조제4호. ‘제3급감염병’의 정의 중 ‘24시간 이내’. -/
abbrev bound2i4 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제3조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application3 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제7조제1항. 감염병 예방 및 관리 계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 감염병 예방 및 관리 계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item2s2 item2s3 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item2s2 ∧ item2s3 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6

/-- 제7조제5항. 감염병 예방 및 관리 계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조의3제1항. 내성균 관리대책 중 ‘5년마다’. -/
abbrev cycle8s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조의3제2항. 내성균 관리대책 중 각 호의 결합(모두). -/
abbrev allItems8s3p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제8조의4제3항. 업무의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조의7제2항. 감염병통합관리협의기구 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 위원회의 구성 중 ‘30명 이내’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제10조제2항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조제1항. 의사 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제3항. 의사 등의 신고 중 ‘24시간 이내’. -/
abbrev bound11p3 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제11조제3항. 의사 등의 신고 중 ‘7일 이내’. -/
abbrev bound11p3n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제11조제4항. 의사 등의 신고 중 ‘24시간 이내’. -/
abbrev bound11p4 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제12조제1항. 그 밖의 신고의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 인수공통감염병의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제5항. 감염병 표본감시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제7항. 감염병 표본감시 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의5제1항. 감염병 교육의 실시 중 ‘1회 이상’. -/
abbrev bound18s5p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제21조제6항. 고위험병원체의 분리, 분양ㆍ이동 및 이동신고 중 ‘매년’의 주기. -/
abbrev annual21p6 (years : Nat) : Prop :=
  years = 1

/-- 제22조제4항. 고위험병원체의 반입 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제4항제2호. 고위험병원체의 반입 허가 등 중 ‘1년 이내’. -/
abbrev bound22p4i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조의2제1항. 고위험병원체 취급시설의 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의2제1항. 고위험병원체 취급시설의 허가취소 등 중 ‘1년 이내’. -/
abbrev bound23s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조의2제2항. 고위험병원체 취급시설의 허가취소 등 중 ‘90일 이내’. -/
abbrev bound23s2p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제23조의4제1항. 고위험병원체의 취급 기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의4제1항제2호. 고위험병원체의 취급 기준 중 ‘2년 이상’. -/
abbrev bound23s4p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제23조의4제1항제3호. 고위험병원체의 취급 기준 중 ‘4년 이상’. -/
abbrev bound23s4p1i3 (years : Nat) : Prop :=
  years ≥ 4

/-- 제23조의5제1항. 고위험병원체 취급 교육 중 ‘매년’의 주기. -/
abbrev annual23s5p1 (years : Nat) : Prop :=
  years = 1

/-- 제25조제1항. 임시예방접종 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의4제2항. 예방접종통합관리시스템의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조제2항. 감염병 위기관리대책의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems34p2 (item1 item2 item3 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item5s2 ∧ item6

/-- 제34조의2제3항. 감염병위기 시 정보공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의2. 감염병 대비 의료ㆍ방역 물품 공급의 우선순위 등 분배기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의5제2항. 감염병관리통합정보시스템 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation40s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제41조제2항. 감염병환자등의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제3항. 감염병환자등의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제1항. 감염병에 관한 강제처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5

/-- 제42조제6항. 감염병에 관한 강제처분 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation42p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제46조. 건강진단 및 예방접종 등의 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제3항. 감염병의 예방 조치 중 ‘3개월 이내’. -/
abbrev bound49p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제52조제3항. 소독업의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제3항제3호. 소독업의 신고 등 중 ‘6개월 이상’. -/
abbrev bound52p3i3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제52조의2제1항. 소독업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조의2제2항. 소독업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조의2제3항. 소독업자의 지위승계 중 ‘1개월 이내’. -/
abbrev bound52s2p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제53조제1항. 소독업의 휴업 등의 신고 중 ‘30일 이상’. -/
abbrev bound53p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제58조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조. 시정명령 중 ‘1개월 이상’. -/
abbrev bound58 (months : Nat) : Prop :=
  months ≥ 1

/-- 제59조제1항. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제59조제1항. 영업정지 등 중 ‘6개월 이내’. -/
abbrev bound59p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제60조의2제1항. 역학조사관 중 ‘100명 이상’. -/
abbrev bound60s2p1 (people : Nat) : Prop :=
  people ≥ 100

/-- 제60조의2제1항. 역학조사관 중 ‘2명 이상’. -/
abbrev bound60s2p1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제60조의2제1항. 역학조사관 중 ‘1명 이상’. -/
abbrev bound60s2p1n3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제60조의2제2항. 역학조사관 중 ‘1명 이상’. -/
abbrev bound60s2p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제60조의2제3항. 역학조사관 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조제2호. 국가가 보조할 경비 중 ‘2분의 1 이상’. -/
abbrev ratio68i2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제70조제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제70조의2제2항. 손실보상심의위원회 중 ‘20인 이내’. -/
abbrev bound70s2p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제71조제3항. 예방접종 등에 따른 피해의 국가보상 중 ‘120일 이내’. -/
abbrev bound71p3 (days : Nat) : Prop :=
  days ≤ 120

/-- 제75조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조의2제2항. 정보 제공 요청 및 정보 확인 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation76s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제76조의3제1항. 개인정보처리 보고서 작성 및 공개 중 ‘매년’의 주기. -/
abbrev annual76s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제76조의6. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem77 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조. 벌칙 중 ‘5년 이하’. -/
abbrev bound77 (years : Nat) : Prop :=
  years ≤ 5

/-- 제77조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount77 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제78조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem78 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조. 벌칙 중 ‘3년 이하’. -/
abbrev bound78 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount78 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제79조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item2 item2s2 item2s3 item3 item3s2 item3s3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5

/-- 제79조. 벌칙 중 ‘2년 이하’. -/
abbrev bound79 (years : Nat) : Prop :=
  years ≤ 2

/-- 제79조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount79 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제79조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제79조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound79s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제79조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount79s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제79조의3. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79s3 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제79조의3. 벌칙 중 ‘1년 이하’. -/
abbrev bound79s3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제79조의3. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount79s3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제79조의4. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조의4. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount79s4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제80조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem80 (item1 item2 item2s2 item3 item5 item6 item7 item8 item8s2 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9

/-- 제80조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount80 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제81조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem81 (item3 item4 item6 item7 item8 item8s2 item9 item10 item11 : Prop) : Prop :=
  item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11

/-- 제81조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount81 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제82조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare82 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제83조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제83조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount83p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제83조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount83p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제83조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p3 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제83조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount83p3 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제83조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제83조제4항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount83p4 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.InfectiousDiseases
