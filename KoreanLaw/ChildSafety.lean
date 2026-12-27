import KoreanLaw.Core

/-! 어린이안전관리에 관한 법률 -/

namespace KoreanLaw.ChildSafety

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1호. ‘어린이’의 정의 중 ‘13세 미만’. -/
abbrev bound3i1 (age : Nat) : Prop :=
  age < 13

/-- 제7조제1항. 어린이안전 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 어린이안전 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제8조제1항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 업무의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제2항. 안전사고 예방을 위한 실태조사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의2제2항. 어린이안전교육관리시스템의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ChildSafety
