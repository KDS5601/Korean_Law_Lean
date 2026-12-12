import KoreanLaw.Core

/-! 국가보훈 기본법 -/

namespace KoreanLaw.VeteransPolicy

/-- 제4조. 다른 법률과의 관계. -/
abbrev legislation (enactVeteransLaw amendVeteransLaw fitsPurpose fitsPrinciples : Prop) : Prop :=
  (enactVeteransLaw ∨ amendVeteransLaw) → fitsPurpose ∧ fitsPrinciples

/-- 제5조제1항. 국가와 지방자치단체의 책무. -/
abbrev recognition (state localGov promotionEffort recognitionEffort : Prop) : Prop :=
  (state ∨ localGov) → promotionEffort ∧ recognitionEffort

/-- 제8조제1항. 국가보훈발전 기본계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound8p1 (years : Nat) : Prop := years = 5

/-- 제8조제2항. 국가보훈발전 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제13조제1항. 위원회의 구성 중 수치 기준 ‘35명 이내’. -/
abbrev bound13p1 (people : Nat) : Prop := people ≤ 35

/-- 제16조. 국가보훈정책 수립을 위한 조사 중 수치 기준 ‘3년마다’. -/
abbrev bound16 (years : Nat) : Prop := years = 3

/-- 제20조제3항. 예우 및 지원을 받을 권리 중 각 호의 결합(어느 하나). -/
abbrev items20p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.VeteransPolicy
