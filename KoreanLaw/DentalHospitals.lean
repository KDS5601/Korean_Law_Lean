import KoreanLaw.Core

/-! 국립대학치과병원 설치법 -/

namespace KoreanLaw.DentalHospitals

/-- 제21조제1항. 국립대학치과병원장의 결산서 감사 후 이사회 의결과 다음 회계연도 개시 후 장관 제출. -/
abbrev accounts (audited boardAfterAudit submittedToMinister : Prop) (months : Nat) : Prop :=
  audited ∧ boardAfterAudit ∧ submittedToMinister ∧ months ≤ 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제2항. 임원 중 ‘1인 이상’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제12조제6항. 치과병원장 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제7항. 치과병원장 중 ‘3분의 2 이상’. -/
abbrev ratio12p7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제21조제1항. 결산서의 제출 등 중 ‘2개월 이내’. -/
abbrev bound21p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제24조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DentalHospitals
