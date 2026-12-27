import KoreanLaw.Core

/-! 정보통신 진흥 및 융합 활성화 등에 관한 특별법 -/

namespace KoreanLaw.CommunicationsConvergence

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 및 시행 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 기본계획의 수립 및 시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제5조제4항. 기본계획의 수립 및 시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 실행계획의 수립 및 시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제3항. 실행계획의 수립 및 시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 정보통신 전략위원회의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제2항. 정보통신 전략위원회의 설치 등 중 ‘25명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제7조제2항제1호. 정보통신 전략위원회의 설치 등 중 ‘15년 이상’. -/
abbrev bound7p2i1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제7조제2항제2호. 정보통신 전략위원회의 설치 등 중 ‘15년 이상’. -/
abbrev bound7p2i2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제7조제2항제3호. 정보통신 전략위원회의 설치 등 중 ‘15년 이상’. -/
abbrev bound7p2i3 (years : Nat) : Prop :=
  years ≥ 15

/-- 제7조제2항제4호. 정보통신 전략위원회의 설치 등 중 ‘15년 이상’. -/
abbrev bound7p2i4 (years : Nat) : Prop :=
  years ≥ 15

/-- 제8조제2항. 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의2제2항. 신기술ㆍ서비스심의위원회 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의2제2항. 신기술ㆍ서비스심의위원회 운영 등 중 ‘2분의 1 이상’. -/
abbrev ratio10s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제11조제2항. 국내 전문인력의 양성 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제12조의2제1항. 산업기능요원 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual12s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제2항. 해외 우수 인력의 발굴ㆍ육성 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제15조제1항. 유망 기술ㆍ서비스 등의 지정 등 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조제5항. 기술ㆍ서비스 등의 품질인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 소프트웨어 융합의 촉진 중 각 호의 결합(모두). -/
abbrev allItems25p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제28조제3항. 공공부문의 정보통신장비 구축사업 중 ‘매년’의 주기. -/
abbrev annual28p3 (years : Nat) : Prop :=
  years = 1

/-- 제28조제4항. 공공부문의 정보통신장비 구축사업 중 ‘매년’의 주기. -/
abbrev annual28p4 (years : Nat) : Prop :=
  years = 1

/-- 제36조제3항. 신규 정보통신융합등 기술ㆍ서비스의 신속처리 중 ‘30일 이내’. -/
abbrev bound36p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제3항. 신규 정보통신융합등 기술ㆍ서비스의 신속처리 중 ‘30일 이내’. -/
abbrev bound36p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조제1항. 임시허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제4항제1호. 임시허가 중 ‘15일 이내’. -/
abbrev bound37p4i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제37조제6항. 임시허가 중 ‘2년 이하’. -/
abbrev bound37p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조제1항. 임시허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제1항제5호. 임시허가의 취소 중 ‘2년 이내’. -/
abbrev bound38p1i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조의2제1항. 실증을 위한 규제특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조의2제4항. 실증을 위한 규제특례 중 ‘2년 이하’. -/
abbrev bound38s2p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조의2제5항. 실증을 위한 규제특례 중 ‘30일 이내’. -/
abbrev bound38s2p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조의2제5항. 실증을 위한 규제특례 중 ‘90일 이내’. -/
abbrev bound38s2p5n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제38조의2제7항제1호. 실증을 위한 규제특례 중 ‘15일 이내’. -/
abbrev bound38s2p7i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제38조의4제1항. 실증을 위한 규제특례 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조의4제1항제5호. 실증을 위한 규제특례 지정의 취소 중 ‘2년 이내’. -/
abbrev bound38s4p1i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조의5제1항. 실증을 위한 규제특례의 연장 등 중 ‘2년 이하’. -/
abbrev bound38s5p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조의5제9항. 실증을 위한 규제특례의 연장 등 중 ‘30일 이내’. -/
abbrev bound38s5p9 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item1s2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제44조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound44p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제44조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제44조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount44p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제45조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare45 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제46조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CommunicationsConvergence
