import KoreanLaw.Core

/-! 주류 면허 등에 관한 법률 -/

namespace KoreanLaw.LiquorLicenses

/-- 제8조제3항. 세무서장의 신고 접수일부터 신고인에 대한 수리 여부 통지. -/
abbrev notice (reportReceived acceptanceDecisionNotified : Prop) (days : Nat) : Prop :=
  reportReceived → acceptanceDecisionNotified ∧ days ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 주류 제조면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제4항. 주류 제조면허 중 ‘2명 이상’. -/
abbrev bound3p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제3조제7항. 주류 제조면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제2항. 주류 판매업면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조. 면허등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제7조제7호. 면허등의 제한 중 ‘100만원 이상’(원 단위). -/
abbrev amount7i7 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제8조제3항. 제조장 및 판매장의 이전 중 ‘15일 이내’. -/
abbrev bound8p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제11조제1항. 주류의 제조 또는 반출의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제11조제1항. 주류의 제조 또는 반출의 정지 중 ‘3개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조. 주류 판매 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조. 주류 판매 정지 중 ‘3개월 이내’. -/
abbrev bound12 (months : Nat) : Prop :=
  months ≤ 3

/-- 제13조제1항. 주류 제조면허의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제13조제1항제5호. 주류 제조면허의 취소 중 ‘6개월 이내’. -/
abbrev bound13p1i5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항제12호. 주류 제조면허의 취소 중 ‘3회 이상’. -/
abbrev bound13p1i12 (times : Nat) : Prop :=
  times ≥ 3

/-- 제14조의2제1항. 주류 판매업면허의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제28조제2항. 제조ㆍ저장 용기의 신고 중 ‘15일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제34조제1항. 몰취 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 면허등의 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.LiquorLicenses
