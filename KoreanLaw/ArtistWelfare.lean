import KoreanLaw.Core

/-! 예술인 복지법 -/

namespace KoreanLaw.ArtistWelfare

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application2s2 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제3조의2제1항. 예술 활동의 증명 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의2제1항. 예술인 복지정책 기본계획 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의2제2항. 예술인 복지정책 기본계획 중 각 호의 결합(모두). -/
abbrev allItems4s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제4조의2제3항. 예술인 복지정책 기본계획 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제4조의3제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle4s3p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조의3제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조의4. 보고 및 검사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound12p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제14조제2항. 사업연도 및 사업계획서 중 ‘매년’의 주기. -/
abbrev annual14p2 (years : Nat) : Prop :=
  years = 1

/-- 제15조의2제3항. 자료제공의 요청 및 전산망의 이용 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조. 벌칙 중 ‘3년 이하’. -/
abbrev bound17 (years : Nat) : Prop :=
  years ≤ 3

/-- 제17조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount17 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제18조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item1s2 item1s3 item1s4 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item3s2 ∨ item4

/-- 제18조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ArtistWelfare
