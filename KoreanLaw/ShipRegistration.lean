import KoreanLaw.Core

/-! 선박등기법 -/

namespace KoreanLaw.ShipRegistration

/-- 제6조. 시행사항의 대법원규칙 위임. -/
abbrev implementation (necessaryForImplementation setBySupremeCourtRule : Prop) : Prop :=
  necessaryForImplementation → setBySupremeCourtRule

end KoreanLaw.ShipRegistration
