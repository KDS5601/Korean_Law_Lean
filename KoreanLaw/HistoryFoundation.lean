import KoreanLaw.Core

/-! 동북아역사재단 설립ㆍ운영에 관한 법률 -/

namespace KoreanLaw.HistoryFoundation

/-- 제7조제6항. 이사장·이사와 감사의 임기 및 중임 한도와 당연직 이사 재임기간 특례. -/
abbrev term (auditor exOfficio : Prop) (months repeats inOfficeMonths : Nat) : Prop :=
  (¬exOfficio → (auditor → months = 24) ∧ (¬auditor → months = 36) ∧ repeats ≤ 1) ∧
    (exOfficio → months = inOfficeMonths)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 임원 중 ‘20인 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제8조. 임ㆍ직원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조. 벌칙 중 ‘2년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.HistoryFoundation
