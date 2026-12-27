import KoreanLaw.Core

/-! 서울대학교치과병원 설치법 -/

namespace KoreanLaw.SeoulDentalHospital

/-- 제10조제7항. 제6항제1호부터 제3호에 따른 원장 해임 건의 전 의결. 분모는 이사장을 포함한 이사 정수다. -/
abbrev removalVote (seats yes : Nat) : Prop :=
  0 < seats ∧ yes ≤ seats ∧ 2 * seats ≤ 3 * yes

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제8조제2항. 임원 중 ‘1명 이상’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제10조제6항. 치과병원장 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제7항. 치과병원장 중 ‘3분의 2 이상’. -/
abbrev ratio10p7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제22조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SeoulDentalHospital
