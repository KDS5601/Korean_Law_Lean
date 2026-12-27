import KoreanLaw.Core

/-! 각급 법원의 설치와 관할구역에 관한 법률 -/

namespace KoreanLaw.CourtDistricts

/-- 제3조. 지방법원ㆍ가정법원 지원의 합의부 설치 원칙과 예외. -/
abbrev panel (branch exceptedByCourtRule installed : Prop) : Prop :=
  ((branch ∧ ¬exceptedByCourtRule) → installed) ∧ ((branch ∧ exceptedByCourtRule) → ¬installed)

end KoreanLaw.CourtDistricts
