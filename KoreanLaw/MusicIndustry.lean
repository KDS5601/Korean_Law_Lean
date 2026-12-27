import KoreanLaw.Core

/-! 음악산업진흥에 관한 법률 -/

namespace KoreanLaw.MusicIndustry

/-- 제16조제2항. 온라인음악서비스제공업의 신고 의무와 대통령령상 예외. -/
abbrev onlineService (intendsBusiness exemptByDecree reported : Prop) : Prop :=
  intendsBusiness ∧ ¬exemptByDecree → reported

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 음악산업진흥종합계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제19조. 영업의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 영업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제3항. 영업의 승계 등 중 ‘30일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제4항. 영업의 승계 등 중 ‘7일 이내’. -/
abbrev bound23p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제24조제1항. 폐업 및 직권말소 중 ‘30일 이내’. -/
abbrev bound24p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제1항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound27p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제2항. 등록취소 등 중 ‘7일 이내’. -/
abbrev bound27p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제28조제1항. 과징금 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과징금 부과 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제2항. 과징금 부과 중 ‘매년’의 주기. -/
abbrev annual28p2 (years : Nat) : Prop :=
  years = 1

/-- 제30조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제34조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제34조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제34조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound34p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount34p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제34조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound34p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제4항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount34p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제34조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare35 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제36조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제36조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MusicIndustry
