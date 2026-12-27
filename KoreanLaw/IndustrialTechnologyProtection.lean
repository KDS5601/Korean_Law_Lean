import KoreanLaw.Core

/-! 산업기술의 유출방지 및 보호에 관한 법률 -/

namespace KoreanLaw.IndustrialTechnologyProtection

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 종합계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제4항. 종합계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 산업기술보호위원회의 설치 등 중 ‘25인 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제7조제2항. 산업기술보호위원회의 설치 등 중 ‘5인 이상’. -/
abbrev bound7p2n2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제9조의2제3항. 국가핵심기술 해당 여부 판정 등 중 ‘30일 이내’. -/
abbrev bound9s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의3제1항. 국가핵심기술 보유기관 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의3제1항. 국가핵심기술 보유기관 등록 등 중 ‘30일 이내’. -/
abbrev bound9s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의3제2항. 국가핵심기술 보유기관 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의3제2항. 국가핵심기술 보유기관 등록 등 중 ‘30일 이내’. -/
abbrev bound9s3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의4제2항. 국가핵심기술의 정보 비공개 중 ‘20일 이내’. -/
abbrev bound9s4p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제11조제8항. 국가핵심기술의 수출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제9항. 국가핵심기술의 수출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조의2제3항. 국가핵심기술을 보유하는 대상기관의 해외인수ㆍ합병등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조의2제10항. 국가핵심기술을 보유하는 대상기관의 해외인수ㆍ합병등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의2제11항. 국가핵심기술을 보유하는 대상기관의 해외인수ㆍ합병등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p11 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제11조의3제1항. 이행강제금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount11s3p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제11조의3제2항. 이행강제금 중 ‘2회 이내’. -/
abbrev bound11s3p2 (times : Nat) : Prop :=
  times ≤ 2

/-- 제14조. 산업기술의 유출 및 침해행위 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제17조제2항. 산업기술보호를 위한 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조의2제1항. 국회 자료제출 중 ‘매년’의 주기. -/
abbrev annual17s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제2항. 산업기술분쟁조정위원회 중 ‘15인 이내’. -/
abbrev bound23p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제23조제3항. 산업기술분쟁조정위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제6항. 산업기술분쟁조정위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes23p6 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제24조제1항. 조정부 중 ‘5인 이내’. -/
abbrev bound24p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제25조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제34조. 비밀유지의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item2s2 item2s3 item3 item3s2 item3s3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제36조제1항. 벌칙 중 ‘3년 이상’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제36조제1항. 벌칙 중 ‘65억원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 6500000000

/-- 제36조제2항. 벌칙 중 ‘15년 이하’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 15

/-- 제36조제2항. 벌칙 중 ‘30억원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 3000000000

/-- 제36조제3항. 벌칙 중 ‘10년 이하’. -/
abbrev bound36p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제36조제3항. 벌칙 중 ‘10억원 이하’(원 단위). -/
abbrev amount36p3 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제36조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound36p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제4항. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount36p4 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제36조제6항. 벌칙 중 ‘5년 이하’. -/
abbrev bound36p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조제6항. 벌칙 중 ‘10년 이하’. -/
abbrev bound36p6n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제36조제6항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount36p6 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제36조의2제1항. 비밀유지명령 위반죄 중 ‘5년 이하’. -/
abbrev bound36s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조의2제1항. 비밀유지명령 위반죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount36s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제37조제1항. 예비ㆍ음모 중 ‘3년 이하’. -/
abbrev bound37p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제37조제1항. 예비ㆍ음모 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제2항. 예비ㆍ음모 중 ‘2년 이하’. -/
abbrev bound37p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제37조제2항. 예비ㆍ음모 중 ‘2천만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제38조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제39조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제39조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.IndustrialTechnologyProtection
