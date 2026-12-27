import KoreanLaw.Core

/-! 한국고용노동교육원법 -/

namespace KoreanLaw.LaborEducation

/-- 제17조제2항. 교육원 세입·세출 결산서의 감사인 선정과 회계감사 후 고용노동부장관 제출. -/
abbrev audit (prepared accountant accountingFirm audited submitted : Prop) (monthsAfterYearEnd :
    Nat) : Prop :=
  prepared ∧ (accountant ∨ accountingFirm) ∧ audited ∧ submitted ∧ monthsAfterYearEnd ≤ 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제1항. 임원의 구성 등 중 ‘15명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제12조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio12p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제17조제2항. 사업계획서 및 예산서의 승인 등 중 ‘2개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제24조. 벌칙 중 ‘2년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제25조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LaborEducation
