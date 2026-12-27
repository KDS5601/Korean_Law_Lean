import KoreanLaw.Core

/-! 장애인기업활동 촉진법 -/

namespace KoreanLaw.DisabilityEnterprises

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 장애인기업활동촉진에 관한 기본계획 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 장애인기업활동촉진에 관한 기본계획 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제3항. 장애인기업활동촉진에 관한 기본계획 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 실태조사 및 통계작성 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제4항. 실태조사 및 통계작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의2제2항. 장애인기업의 확인 등 중 ‘3년 이내’. -/
abbrev bound18s2p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조의2제3항. 장애인기업의 확인 등 중 ‘3년 이내’. -/
abbrev bound18s2p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조의3제1항. 장애인기업의 확인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p1 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제20조. 벌칙 중 ‘3년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare20s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제21조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제21조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.DisabilityEnterprises
