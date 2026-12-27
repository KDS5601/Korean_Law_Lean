import KoreanLaw.Core

/-! 대안교육기관에 관한 법률 -/

namespace KoreanLaw.AlternativeEducation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 대안교육기관의 설립ㆍ운영의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제3항. 대안교육기관의 설립ㆍ운영의 등록 등 중 ‘1개월 이내’. -/
abbrev bound5p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제7조제1항. 대안교육기관의 등록 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조제3항. 대안교육기관 등록운영위원회 중 ‘7명 이상 9명 이내’. -/
abbrev bound9p3 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 9

/-- 제9조제5항. 대안교육기관 등록운영위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes9p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제9조제6항. 대안교육기관 등록운영위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 대안교육기관의 실태조사 중 ‘5년마다’. -/
abbrev cycle12p1 (years : Nat) : Prop :=
  years = 5

/-- 제12조제2항. 대안교육기관의 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 교원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제17조제2항제7호. 교원의 자격 중 ‘100만원 이상’(원 단위). -/
abbrev amount17p2i7 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제24조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.AlternativeEducation
