import KoreanLaw.Core

/-! 예산회계에관한특례법 -/

namespace KoreanLaw.BudgetExceptions

/-- 제3조. 시행에 필요한 사항의 대통령령 위임. -/
abbrev implementation (necessaryForImplementation setByDecree : Prop) : Prop :=
  necessaryForImplementation → setByDecree

end KoreanLaw.BudgetExceptions
