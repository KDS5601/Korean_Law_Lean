import KoreanLaw.Core

/-! 한류산업진흥 기본법 -/

namespace KoreanLaw.KoreanWave

/-- 제4조제1항. 국가 등의 책무. -/
abbrev promotion (state policyAdopted implemented : Prop) : Prop :=
  state → policyAdopted ∧ implemented

/-- 제5조. 다른 법률과의 관계. -/
abbrev applicability (promotionMatter specialRule thisActApplies : Prop) : Prop :=
  promotionMatter ∧ ¬ specialRule → thisActApplies

/-- 제6조제1항. 한류산업등의 진흥에 관한 중ㆍ장기 기본계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound6p1 (years : Nat) : Prop := years = 5

/-- 제7조제1항. 한류산업등의 진흥에 관한 시행계획의 수립 등 중 주기 ‘매년’. -/
def intervalYears7p1 : Nat := 1

/-- 제8조제1항. 실태조사 중 주기 ‘매년’. -/
def intervalYears8p1 : Nat := 1

/-- 제9조제1항. 연차보고서 중 주기 ‘매년’. -/
def intervalYears9p1 : Nat := 1

/-- 제19조제1항. 전담기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev items19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 과태료 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound25p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

end KoreanLaw.KoreanWave
