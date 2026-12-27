import KoreanLaw.Core

/-! 온라인투자연계금융업 및 이용자 보호에 관한 법률 -/

namespace KoreanLaw.OnlineInvestment

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 등록 중 ‘2개월 이내’. -/
abbrev bound5p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제5조제5항. 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 변경등록 중 ‘15일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제12조제4항제1호. 온라인투자연계금융업 관련 준수사항 중 ‘100분의 80 이하’. -/
abbrev ratio12p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 80 * base

/-- 제12조제4항제2호. 온라인투자연계금융업 관련 준수사항 중 ‘100분의 100 이하’. -/
abbrev ratio12p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 100 * base

/-- 제14조제3항. 겸영업무ㆍ부수업무의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 내부통제기준 중 ‘1명 이상’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조제1항. 광고 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조제2항. 연계투자계약의 체결 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제2항. 신용정보 및 개인정보의 보호 중 ‘1회 이상’. -/
abbrev bound30p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제30조제2항. 신용정보 및 개인정보의 보호 중 ‘3개월 이내’. -/
abbrev bound30p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제1항. 대출한도 및 투자한도 중 ‘100분의 10 이내’. -/
abbrev ratio32p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제35조제1항. 금융기관 등의 연계투자에 관한 특례 중 ‘100분의 40 이내’. -/
abbrev ratio35p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제45조. 금융위원회의 조치명령권 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제49조제1항. 영업정지 및 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20

/-- 제49조제1항. 영업정지 및 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound49p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제49조제2항. 영업정지 및 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제50조제2항. 온라인투자연계금융업자에 대한 과징금 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제51조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound51p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제51조제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제52조제3항. 과징금의 납부기한 연기 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제55조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound55p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제55조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제55조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound55p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제55조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount55p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제56조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare56 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제57조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21

/-- 제57조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제57조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount57p2 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.OnlineInvestment
