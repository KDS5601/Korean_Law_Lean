import KoreanLaw.Core

/-! 국립공원공단법 -/

namespace KoreanLaw.ParkService

/-- 제4조제1항. 공단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems3s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제5조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound5p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제26조. 벌칙 중 ‘2년 이하’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.ParkService
