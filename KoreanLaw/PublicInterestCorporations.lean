import KoreanLaw.Core

/-! 공익법인의 설립ㆍ운영에 관한 법률 -/

namespace KoreanLaw.PublicInterestCorporations

/-- 제5조제3항. 이사와 감사의 한 임기 상한. 연임 횟수와 구별한다. -/
abbrev termLimit (director : Bool) (years : Nat) : Prop :=
  years ≤ (if director then 4 else 2)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 임원 등 중 ‘5명 이상 15명 이하’. -/
abbrev bound5p1 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 15

/-- 제5조제6항. 임원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제2항. 이사회의 소집 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제2항. 이사회의 소집 중 ‘20일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제8조제4항. 이사회의 소집 중 ‘7일 이상’. -/
abbrev bound8p4 (days : Nat) : Prop :=
  days ≥ 7

/-- 제11조제3항. 재산 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제4항. 재산 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 설립허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제16조제1항제7호. 설립허가의 취소 중 ‘6개월 이내’. -/
abbrev bound16p1i7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제1항제7호. 설립허가의 취소 중 ‘1년 이상’. -/
abbrev bound16p1i7n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제19조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.PublicInterestCorporations
