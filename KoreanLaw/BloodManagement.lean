import KoreanLaw.Core

/-! 혈액관리법 -/

namespace KoreanLaw.BloodManagement

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의3제1항. 헌혈 권장 등 중 ‘매년’의 주기. -/
abbrev annual4s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조의5제1항. 혈액관리기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4s5p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의5제2항. 혈액관리기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4s5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제5조제2항. 혈액관리위원회의 설치 및 운영 중 ‘15명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제1항. 혈액관리업무 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의3제1항. 혈액제제 제조관리자 등 중 ‘1명 이상’. -/
abbrev bound6s3p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제10조의2제1항. 특정수혈부작용 및 채혈부작용의 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의2제3항. 특정수혈부작용 및 채혈부작용의 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제3항. 헌혈환급예치금 및 헌혈환급적립금 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 권한의 위임ㆍ위탁 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 권한의 위임ㆍ위탁 등 중 ‘매년’의 주기. -/
abbrev annual17p3 (years : Nat) : Prop :=
  years = 1

/-- 제17조의2제3항. 사업계획의 제출 등 중 ‘매년’의 주기. -/
abbrev annual17s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제17조의2제4항. 사업계획의 제출 등 중 ‘3개월 이내’. -/
abbrev bound17s2p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조의3제1항. 개설허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조. 벌칙 중 ‘5년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제19조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item9s3 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item10 ∨ item11 ∨ item12

/-- 제19조. 벌칙 중 ‘2년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제20조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조. 벌칙 중 ‘1년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제21조제1항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제21조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제22조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare22 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.BloodManagement
