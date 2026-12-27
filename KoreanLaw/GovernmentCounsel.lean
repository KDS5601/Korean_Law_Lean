import KoreanLaw.Core

/-! 정부법무공단법 -/

namespace KoreanLaw.GovernmentCounsel

/-- 제5조. 공단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 임원 중 ‘10인 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 10

/-- 제9조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조. 임원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제1항. 공단 변호사 중 ‘60명 이내’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≤ 60

/-- 제19조. 수임제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조. 벌칙 중 ‘2년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제34조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.GovernmentCounsel
