import KoreanLaw.Core

/-! 민사조정법 -/

namespace KoreanLaw.CivilConciliation

/-- 제3조제1항. 관할법원 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem3p1
    (item1 : Prop) -- 피신청인에 대한 「민사소송법」 제3조부터 제6조까지의 규정에 따른 보통재판적(普通裁判籍) 소재지
    (item2 : Prop) -- 피신청인의 사무소 또는 영업소 소재지
    (item3 : Prop) -- 피신청인의 근무지
    (item4 : Prop) -- 분쟁의 목적물 소재지
    (item5 : Prop) -- 손해 발생지
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조제1항. 신청 방식. -/
abbrev filing (written oral : Prop) : Prop := written ∨ oral

/-- 제8조. 조정위원회의 수치 요건 ‘2명 이상’. -/
abbrev bound8 (persons : Nat) : Prop := persons ≥ 2

/-- 제10조제2항. 조정위원의 임기 연수. -/
def termYears10p2 : Nat := 2

/-- 제10조제2항. 조정위원의 수치 요건 ‘2년 이내’. -/
abbrev bound10p2 (years : Nat) : Prop := years ≤ 2

/-- 제27조. 조정의 불성립 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem27
    (item1 : Prop) -- 당사자 사이에 합의가 성립되지 아니하는 경우
    (item2 : Prop) -- 성립된 합의의 내용이 적당하지 아니하다고 인정하는 경우
    : Prop :=
  item1 ∨ item2

/-- 제28조. 조정의 성립. -/
abbrev formation (agreement enteredInRecord : Prop) : Prop := agreement ∧ enteredInRecord

/-- 제29조. 재판상 화해와의 효력 관계. -/
def sameEffectAsJudicialSettlement : Bool := true

/-- 제30조. 조정을 갈음하는 결정의 대상과 범위. -/
abbrev substituteDecision (agreement termsUnsuitable contraryToRequest : Prop) : Prop :=
  (¬ agreement ∨ termsUnsuitable) ∧ ¬ contraryToRequest

/-- 제33조제1항. 조정에 관한 조서의 송달 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem33p1
    (item1 : Prop) -- 사건에 관하여 조정을 하지 아니하기로 하는 결정이 있을 때
    (item2 : Prop) -- 조정이 성립되지 아니한 때
    (item3 : Prop) -- 조정을 갈음하는 결정이 있을 때
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 조서 정본 송달 전후의 이의신청. -/
abbrev objection (beforeService : Prop) (weeksSinceService : Nat) : Prop :=
  beforeService ∨ weeksSinceService ≤ 2

/-- 제34조제4항. 이의신청 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem34p4
    (item1 : Prop) -- 제1항에 따른 기간 내에 이의신청이 없는 경우
    (item2 : Prop) -- 이의신청이 취하된 경우
    (item3 : Prop) -- 이의신청이 적법하지 아니하여 대법원규칙으로 정하는 바에 따라 각하결정이 확정된 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제2항. 소멸시효의 중단 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem35p2
    (item1 : Prop) -- 조정신청이 취하된 때
    (item2 : Prop) -- 제31조제2항에 따라 조정신청이 취하된 것으로 보는 때
    : Prop :=
  item1 ∨ item2

/-- 제35조제2항. 소멸시효의 중단의 수치 요건 ‘1개월 이내’. -/
abbrev bound35p2 (months : Nat) : Prop := months ≤ 1

/-- 제36조제1항. 이의신청에 의한 소송으로의 이행 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem36p1
    (item1 : Prop) -- 제26조에 따라 조정을 하지 아니하기로 하는 결정이 있는 경우
    (item2 : Prop) -- 제27조에 따라 조정이 성립되지 아니한 것으로 사건이 종결된 경우
    (item3 : Prop) -- 제30조 또는 제32조에 따른 조정을 갈음하는 결정에 대하여 제34조제1항에 따른 기간 내에 이의신청이 있는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제2항. 벌칙의 수치 요건 ‘2년 이하’. -/
abbrev bound41p2 (years : Nat) : Prop := years ≤ 2

end KoreanLaw.CivilConciliation
