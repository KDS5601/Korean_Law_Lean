import KoreanLaw.Core

/-! 국민경제자문회의법 -/

namespace KoreanLaw.EconomicAdvisory

/-- 제3조제1항. 국민경제자문회의 직위별 정원. 지명위원은 수치 제한에서 제외한다. -/
abbrev composition (chairs deputies exOfficio appointed : Nat) : Prop :=
  chairs = 1 ∧ deputies = 1 ∧ exOfficio ≤ 5 ∧ appointed ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 구성 중 ‘5명 이내’. -/
abbrev bound3p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제3조제1항. 구성 중 ‘30명 이내’. -/
abbrev bound3p1n2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제6조제3항. 회의 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes6p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

end KoreanLaw.EconomicAdvisory
