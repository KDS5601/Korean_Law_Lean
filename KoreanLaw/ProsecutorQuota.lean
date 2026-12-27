import KoreanLaw.Core

/-! 검사정원법 -/

namespace KoreanLaw.ProsecutorQuota

/-- 제1조. 검사 정원. -/
abbrev quota (count : Nat) : Prop :=
  count = 2292

end KoreanLaw.ProsecutorQuota
