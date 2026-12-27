import KoreanLaw.Core

/-! 법령정보의 관리 및 제공에 관한 법률 -/

namespace KoreanLaw.LegalInformation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 법령정보 수집ㆍ관리 및 제공에 관한 계획 중 ‘3년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조제2항. 법령정보 수집ㆍ관리 및 제공에 관한 계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제4조제4항. 법령정보 수집ㆍ관리 및 제공에 관한 계획 중 ‘매년’의 주기. -/
abbrev annual4p4 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 법령정보의 수집 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 발행자의 지정 중 ‘2개월 이내’. -/
abbrev bound11p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제11조제3항. 발행자의 지정 중 ‘3회 이상’. -/
abbrev bound11p3n2 (times : Nat) : Prop :=
  times ≥ 3

end KoreanLaw.LegalInformation
