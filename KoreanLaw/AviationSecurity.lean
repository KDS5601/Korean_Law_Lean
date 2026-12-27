import KoreanLaw.Core

/-! 항공보안법 -/

namespace KoreanLaw.AviationSecurity

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 항공보안 기본계획 중 ‘5년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제3항. 항공보안 기본계획 중 ‘매년’의 주기. -/
abbrev annual9p3 (years : Nat) : Prop :=
  years = 1

/-- 제13조제1항. 보호구역에의 출입허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제1항. 생체정보를 활용한 본인 일치 여부 확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제8항. 승객 등의 검색 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제8항제3호. 승객 등의 검색 등 중 ‘3개월 이내’. -/
abbrev bound15p8i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조의2. 환승 승객 등에 대한 보안검색의 면제 중 각 호의 결합(모두). -/
abbrev allItems17s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제17조의5제1항. 상용화주의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 기장 등의 권한 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 승객의 협조의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제23조제7항. 승객의 협조의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p7 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제27조의2. 항공보안장비 성능 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조의5제1항. 시험기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s5p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조의5제1항. 시험기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound27s5p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제4항. 교육훈련 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제4항제3호. 교육훈련 등 중 ‘2년 이상’. -/
abbrev bound28p4i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제33조제2항. 항공보안 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조의2제4항. 항공보안 자율신고 중 ‘10일 이내’. -/
abbrev bound33s2p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제33조의2제5항. 항공보안 자율신고 중 ‘10일 이내’. -/
abbrev bound33s2p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제35조의2제2항. 항공보안정보체계의 구축 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제37조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제1항. 항공기 파손죄 중 ‘5년 이상’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제39조제2항. 항공기 파손죄 중 ‘7년 이하’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제40조제1항. 항공기 납치죄 등 중 ‘7년 이상’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제40조제4항. 항공기 납치죄 등 중 ‘5년 이하’. -/
abbrev bound40p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제1항. 항공시설 파손죄 중 ‘10년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제41조제2항. 항공시설 파손죄 중 ‘7년 이상’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제42조. 항공기 항로 변경죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제43조. 직무집행방해죄 중 ‘10년 이하’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 10

/-- 제44조. 항공기 위험물건 탑재죄 중 ‘2년 이상 5년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 5

/-- 제44조. 항공기 위험물건 탑재죄 중 ‘2천만원 이상’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≥ 20000000

/-- 제44조. 항공기 위험물건 탑재죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount44n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제45조. 공항운영 방해죄 중 ‘5년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 5

/-- 제45조. 공항운영 방해죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제46조제1항. 항공기 내 폭행죄 등 중 ‘10년 이하’. -/
abbrev bound46p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제46조제2항. 항공기 내 폭행죄 등 중 ‘5년 이하’. -/
abbrev bound46p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조. 항공기 점거 및 농성죄 중 ‘3년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조. 항공기 점거 및 농성죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제48조. 운항 방해정보 제공죄 중 ‘3년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조. 운항 방해정보 제공죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제49조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제49조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound49p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제50조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound50p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound50p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p4 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제50조제4항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50p4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제5항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p5 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제6항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제6항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount50p6 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제50조제7항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제7항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50p7 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조제8항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제8항. 벌칙 중 ‘5백만원 이하’(원 단위). -/
abbrev amount50p8 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제50조제9항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount50p9 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제50조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제51조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3s2 item4 item5 item5s2 item6 item6s2 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3s2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제51조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제51조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount51p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.AviationSecurity
