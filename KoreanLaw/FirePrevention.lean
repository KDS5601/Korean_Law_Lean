import KoreanLaw.Core

/-! 화재의 예방 및 안전관리에 관한 법률 -/

namespace KoreanLaw.FirePrevention

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 화재의 예방 및 안전관리 기본계획 등의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 화재의 예방 및 안전관리 기본계획 등의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제4조제4항. 화재의 예방 및 안전관리 기본계획 등의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual4p4 (years : Nat) : Prop :=
  years = 1

/-- 제4조제7항. 화재의 예방 및 안전관리 기본계획 등의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 통계의 작성 및 관리 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 통계의 작성 및 관리 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 화재안전조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제9조제2항. 화재안전조사단 편성ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제1항. 화재의 예방조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 화재예방강화지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제18조제6항. 화재예방강화지구의 지정 등 중 ‘매년’의 주기. -/
abbrev annual18p6 (years : Nat) : Prop :=
  years = 1

/-- 제22조제2항. 화재안전영향평가심의회 중 ‘12명 이내’. -/
abbrev bound22p2 (people : Nat) : Prop :=
  people ≤ 12

/-- 제24조제3항. 특정소방대상물의 소방안전관리 중 ‘3개월 이내’. -/
abbrev bound24p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제26조제1항. 소방안전관리자 선임신고 등 중 ‘14일 이내’. -/
abbrev bound26p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제30조제1항. 소방안전관리자 자격 및 자격증의 발급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 소방안전관리자 자격의 정지 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조제1항. 소방안전관리자 자격의 정지 및 취소 중 ‘1년 이하’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제1항. 관리의 권원이 분리된 특정소방대상물의 소방안전관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제2항. 소방안전관리대상물 근무자 및 거주자 등에 대한 소방훈련 등 중 ‘30일 이내’. -/
abbrev bound37p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제42조제2항. 진단기관의 지정 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제2항. 진단기관의 지정 및 취소 중 ‘6개월 이내’. -/
abbrev bound42p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제46조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제50조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound50p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제50조제3항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount50p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제52조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제52조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제52조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제52조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount52p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FirePrevention
