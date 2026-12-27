import KoreanLaw.Core

/-! 독립유공자예우에 관한 법률 -/

namespace KoreanLaw.IndependencePatriots

/-- 제5조제4항. 독립유공자의 직계비속이 입양한 한 명을 손자녀로 보는 요건. 1945년 8월 15일 당일을 포함한다. -/
abbrev adoptedGrandchild (noDescendants soleAdoptee onOrAfterLiberation supportedFamily : Prop) :
    Prop :=
  noDescendants ∧ soleAdoptee ∧ (onOrAfterLiberation → supportedFamily)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 적용 대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제5항. 유족 또는 가족의 범위 중 ‘2명 이상’. -/
abbrev bound5p5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조의2제1항. 신상 변동의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제6조의2제3항. 신상 변동의 신고 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제4항. 보상금 중 ‘2명 이상’. -/
abbrev bound12p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제12조제5항. 보상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p5 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제14조제2항. 생활조정수당 중 ‘2명 이상’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조의2제4항. 생활조정수당 지급 신청 중 각 호의 결합(모두). -/
abbrev allItems14s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제17조제6항. 의료지원 중 ‘65세 이상’. -/
abbrev bound17p6 (age : Nat) : Prop :=
  age ≥ 65

/-- 제18조제1항. 대부 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 대부 중 ‘2명 이상’. -/
abbrev bound18p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제19조. 양로지원 중 ‘65세 이상’. -/
abbrev bound19 (age : Nat) : Prop :=
  age ≥ 65

/-- 제19조. 양로지원 중 ‘60세 이상’. -/
abbrev bound19n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제24조제1항. 주택의 우선 공급 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조. 국내 정착 지원에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제1항. 보훈급여금 등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제39조제1항. 이 법 적용 대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제39조제1항제4호. 이 법 적용 대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound39p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제39조제1항제7호. 이 법 적용 대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound39p1i7 (years : Nat) : Prop :=
  years ≥ 1

/-- 제39조제3항. 이 법 적용 대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제39조의2제1항. 자료의 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation39s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제43조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제43조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound43p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제43조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제44조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제44조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount44p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.IndependencePatriots
