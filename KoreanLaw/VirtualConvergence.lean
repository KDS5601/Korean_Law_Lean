import KoreanLaw.Core

/-! 가상융합산업 진흥법 -/

namespace KoreanLaw.VirtualConvergence

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 기본계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제3항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제5항. 기본계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 실태조사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제4항. 전담기관의 지정ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제4항. 지역별 가상융합산업지원센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제4항제2호. 지역별 가상융합산업지원센터 중 ‘6개월 이상’. -/
abbrev bound19p4i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제34조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.VirtualConvergence
