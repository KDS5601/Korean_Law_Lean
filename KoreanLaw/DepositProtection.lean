import KoreanLaw.Core

/-! 예금자보호법 -/

namespace KoreanLaw.DepositProtection

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제9조의3제1항. 위원의 신분보장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제4항. 운영 중 ‘3분의 2 이상’. -/
abbrev ratio10p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제11조제1항. 임원 중 ‘5명 이내’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제11조제1항. 임원 중 ‘7명 이내’. -/
abbrev bound11p1n2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제13조. 임원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조. 임직원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제7항. 부보금융회사에 대한 자료제출 요구 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의2제1항. 손해배상청구권의 대위행사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의2제7항. 손해배상청구권의 대위행사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조의2제8항. 손해배상청구권의 대위행사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s2p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조의4제6항. 상호저축은행 구조조정 특별계정의 설치 등 중 ‘매년’의 주기. -/
abbrev annual24s4p6 (years : Nat) : Prop :=
  years = 1

/-- 제24조의4제7항. 상호저축은행 구조조정 특별계정의 설치 등 중 ‘매년’의 주기. -/
abbrev annual24s4p7 (years : Nat) : Prop :=
  years = 1

/-- 제26조제1항. 차입 중 ‘1년 이내’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조제1항. 보험료의 납부 등 중 ‘매년’의 주기. -/
abbrev annual30p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조제2항. 보험료의 납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의3제1항. 예금보험기금채권상환특별기여금 중 ‘매년’의 주기. -/
abbrev annual30s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제32조제2항. 보험금의 계산 등 중 ‘1억원 이상’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제33조제2항. 보험사고 등의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 지급의 결정 중 ‘2개월 이내’. -/
abbrev bound34p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제36조의4제1항. 임원의 선임 및 권한 등 중 ‘2명 이내’. -/
abbrev bound36s4p1 (people : Nat) : Prop :=
  people ≤ 2

/-- 제36조의5제5항. 정리금융회사의 업무 범위 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36s5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조의7제1항. 정리금융회사의 영업기간 등 중 ‘5년 이내’. -/
abbrev bound36s7p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제38조제1항. 부보금융회사에 대한 자금지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조의3제1항. 채권양도의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조의5제2항. 공평한 손실분담의 원칙 등 중 각 호의 결합(모두). -/
abbrev allItems38s5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제38조의5제6항. 공평한 손실분담의 원칙 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s5p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의6제1항. 경매에 관한 통지 또는 송달의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의4. 벌칙 중 ‘5년 이하’. -/
abbrev bound39s4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제39조의4. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount39s4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조. 벌칙 중 ‘2년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조. 벌칙 중 ‘1년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제44조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount44p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.DepositProtection
