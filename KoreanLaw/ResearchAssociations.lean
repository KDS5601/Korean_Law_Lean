import KoreanLaw.Core

/-! 산업기술연구조합 육성법 -/

namespace KoreanLaw.ResearchAssociations

/-- 제7조. 조합 설립에 필요한 조합원 자격 보유 발기인 수. -/
abbrev founders (formation : Prop) (qualified : Nat) : Prop :=
  formation → 3 ≤ qualified

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조. 조합의 설립 중 ‘3인 이상’. -/
abbrev bound7 (people : Nat) : Prop :=
  people ≥ 3

/-- 제8조제1항. 조합의 설립인가 중 ‘30일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제2항. 조합의 설립인가 중 ‘50일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 50

/-- 제9조제1항. 정관 기재사항 중 각 호의 결합(모두). -/
abbrev allItems9p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제16조. 사업실적 및 결산서의 제출 중 ‘매년’의 주기. -/
abbrev annual16 (years : Nat) : Prop :=
  years = 1

/-- 제19조제1항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.ResearchAssociations
