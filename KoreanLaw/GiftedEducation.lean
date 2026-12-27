import KoreanLaw.Core

/-! 영재교육 진흥법 -/

namespace KoreanLaw.GiftedEducation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제1항. 중앙위원회의 구성 중 ‘15명 이내’. -/
abbrev bound4s2p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제4조의2제2항. 중앙위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조의2제2항제5호. 중앙위원회의 구성 중 ‘5년 이상’. -/
abbrev bound4s2p2i5 (years : Nat) : Prop :=
  years ≥ 5

/-- 제4조의4제1항. 시ㆍ도위원회의 구성 중 ‘15명 이내’. -/
abbrev bound4s4p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제4조의4제2항. 시ㆍ도위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조의4제2항제4호. 시ㆍ도위원회의 구성 중 ‘3년 이상’. -/
abbrev bound4s4p2i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제5조제1항. 영재교육대상자의 선정 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제1항. 특례자 선정에 관한 재심 등 중 ‘30일 이내’. -/
abbrev bound17p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제2항. 특례자 선정에 관한 재심 등 중 ‘30일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조의2제2항. 관계 행정기관 등의 협조 요청 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation18s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.GiftedEducation
