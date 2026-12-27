import KoreanLaw.Core

/-! 한국국토정보공사법 -/

namespace KoreanLaw.LandInformationCorp

/-- 제14조제4항. 한국국토정보공사 채권의 상환일부터 원금과 이자 소멸시효 구별. -/
abbrev bondLimitation (principal : Prop) (periodYears : Nat) : Prop :=
  (principal → periodYears = 5) ∧ (¬principal → periodYears = 3)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 등 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제7조제1항. 임원 중 ‘11명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제16조제2항. 자료 제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조. 벌칙 중 ‘2년 이하’. -/
abbrev bound21 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제22조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LandInformationCorp
