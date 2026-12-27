import KoreanLaw.Core

/-! 국립대학병원 설치법 -/

namespace KoreanLaw.UniversityHospitals

/-- 제14조제4항. 국립대학병원장 임기와 연임 한도. -/
abbrev directorTerm (years renewals : Nat) : Prop :=
  years = 3 ∧ renewals ≤ 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제10조제2항. 임원 중 ‘1명 이상’. -/
abbrev bound10p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제14조제6항. 대학병원장 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제7항. 대학병원장 중 ‘3분의 2 이상’. -/
abbrev ratio14p7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제22조제1항. 결산서의 제출 등 중 ‘2개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제25조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.UniversityHospitals
