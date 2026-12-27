import KoreanLaw.Core

/-! 국제입양에 관한 법률 -/

namespace KoreanLaw.InternationalAdoption

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 양자가 될 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제5항. 중앙당국 간 협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제2항. 가정법원의 입양허가 중 ‘6개월 이내’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제3항. 가정법원의 입양허가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제2항. 중앙당국 간 협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 관계 기관 등에 대한 협조 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제35조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare35 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.InternationalAdoption
