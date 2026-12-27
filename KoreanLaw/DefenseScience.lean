import KoreanLaw.Core

/-! 국방과학연구소법 -/

namespace KoreanLaw.DefenseScience

/-- 제3조제1항. 연구소의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제9조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제21조제2항. 군수품ㆍ국유재산 및 공유재산의 사용허가 등에 관한 특례 중 ‘20년 이내’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제22조. 벌칙 중 ‘5년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제23조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DefenseScience
