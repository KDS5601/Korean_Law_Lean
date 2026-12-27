import KoreanLaw.Core

/-! 각급 법원 판사 정원법 -/

namespace KoreanLaw.JudicialQuota

/-- 제1조. 법원조직법에서 정한 범위의 각급 법원 판사 정원. -/
abbrev judges (count : Nat) : Prop :=
  count = 3584

end KoreanLaw.JudicialQuota
