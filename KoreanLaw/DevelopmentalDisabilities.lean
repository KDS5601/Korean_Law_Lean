import KoreanLaw.Core

/-! 발달장애인 권리보장 및 지원에 관한 법률 -/

namespace KoreanLaw.DevelopmentalDisabilities

/-- 제8조제2항. 의사결정능력을 판단하기 전에 충분한 정보와 필요한 도움을 모두 제공할 의무. -/
abbrev capacityAssessment (judged informed assisted : Prop) : Prop :=
  judged → informed ∧ assisted

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제9조제1항. 성년후견제 이용지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2항. 신고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제17조제2항. 보호조치 등 중 ‘7일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제35조제1항. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제38조제3항. 서비스제공기관의 변경지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제4항. 서비스제공기관의 변경지정 등 중 ‘2년 이내’. -/
abbrev bound38p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조. 벌칙 중 ‘1년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제44조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DevelopmentalDisabilities
