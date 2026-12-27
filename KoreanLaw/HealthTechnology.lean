import KoreanLaw.Core

/-! 보건의료기술 진흥법 -/

namespace KoreanLaw.HealthTechnology

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application2s2 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제4조제1항. 보건의료기술육성기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 보건의료기술육성기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제8조의2제3항. 보건신기술 인증표시의 사용 등 중 ‘매년’의 주기. -/
abbrev annual8s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 보건신기술 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제3항. 연구중심병원의 인증 등 중 ‘3년마다’. -/
abbrev cycle15p3 (years : Nat) : Prop :=
  years = 3

/-- 제15조의2제1항. 연구중심병원의 인증 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조의2제2항. 연구중심병원의 인증 취소 중 ‘1년 이내’. -/
abbrev bound15s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제1호. 연구중심병원의 책무 중 ‘3년마다’. -/
abbrev cycle16i1 (years : Nat) : Prop :=
  years = 3

/-- 제20조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems20p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제23조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound23p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제23조제3항. 임원 중 ‘2명 이내’. -/
abbrev bound23p3 (people : Nat) : Prop :=
  people ≤ 2

/-- 제28조의13제3항. 산병연협력계약 중 각 호의 결합(모두). -/
abbrev allItems28s13p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제28조의14제5항. 지식재산권의 취득ㆍ관리 중 각 호의 결합(모두). -/
abbrev allItems28s14p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제28조의17제1항. 임원 중 ‘11명 이내’. -/
abbrev bound28s17p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제28조의17제3항. 임원 중 ‘2명 이내’. -/
abbrev bound28s17p3 (people : Nat) : Prop :=
  people ≤ 2

/-- 제29조. 벌칙 중 ‘2년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제30조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.HealthTechnology
