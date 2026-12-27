import KoreanLaw.Core

/-! 파견근로자 보호 등에 관한 법률 -/

namespace KoreanLaw.DispatchedWorkers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 근로자파견 대상 업무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제4항제2호. 파견기간 중 ‘3개월 이내’. -/
abbrev bound6p4i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조의2제1항. 고용의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조. 허가의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조제1항. 허가의 기준 중 각 호의 결합(모두). -/
abbrev allItems9p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제12조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 item23 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22 ∨ item23

/-- 제12조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound12p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제2항. 허가의 취소 등 중 ‘1개월 이상’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제14조. 겸업금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제4항. 차별적 처우의 금지 및 시정 등 중 ‘4명 이하’. -/
abbrev bound21p4 (people : Nat) : Prop :=
  people ≤ 4

/-- 제39조제2항. 자료의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation39p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제42조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound42p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제42조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조. 벌칙 중 ‘3년 이하’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 3

/-- 제43조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제43조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound43s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제44조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조. 벌칙 중 ‘1년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare45 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제46조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제46조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount46p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제46조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount46p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제46조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제46조제5항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount46p5 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DispatchedWorkers
