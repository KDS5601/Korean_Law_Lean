import KoreanLaw.Core

/-! 위기 임신 및 보호출산 지원과 아동 보호에 관한 특별법 -/

namespace KoreanLaw.CrisisPregnancy

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘위기임산부’의 정의 중 ‘6개월 미만’. -/
abbrev bound2i1 (months : Nat) : Prop :=
  months < 6

/-- 제4조제1항. 실태조사 등 중 ‘3년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조제2항. 실태조사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제4항. 보호출산 신청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 출생사실의 통보 등 중 ‘14일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제5항. 출생사실의 통보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 아동의 보호조치 중 ‘7일 이상’. -/
abbrev bound12p1 (days : Nat) : Prop :=
  days ≥ 7

/-- 제22조제1항. 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조. 벌칙 중 ‘3년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.CrisisPregnancy
