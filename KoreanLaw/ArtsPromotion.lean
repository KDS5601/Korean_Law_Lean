import KoreanLaw.Core

/-! 문화예술진흥법 -/

namespace KoreanLaw.ArtsPromotion

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제3항. 문화시설에 관한 실태조사 및 통계작성 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 전문예술법인ㆍ단체의 지정ㆍ육성 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제4항. 전문예술법인ㆍ단체의 지정ㆍ육성 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제7항. 전문예술법인ㆍ단체의 지정ㆍ육성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제3항. 건축물에 대한 미술작품의 설치 등 중 ‘100분의 1 이하’. -/
abbrev ratio9p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 1 * base

/-- 제11조제2항. 장려금 지급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems22p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제23조제1항. 위원회의 구성 중 ‘15명 이내’. -/
abbrev bound23p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제27조. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제3항. 위원의 직무상 독립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 위원회의 회의 등 중 ‘3분의 1 이상’. -/
abbrev ratio31p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제32조제2항. 소위원회 중 ‘1명 이상’. -/
abbrev bound32p2 (people : Nat) : Prop :=
  people ≥ 1

end KoreanLaw.ArtsPromotion
