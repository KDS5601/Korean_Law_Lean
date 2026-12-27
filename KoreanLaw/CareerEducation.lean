import KoreanLaw.Core

/-! 진로교육법 -/

namespace KoreanLaw.CareerEducation

/-- 제6조제1항. 교육부장관의 진로교육 현황조사와 그 결과 공개. -/
abbrev survey (conducted resultsPublic : Prop) : Prop :=
  conducted ∧ resultsPublic

/-- 제7조. 현직 및 전직 담당자의 직무상 알게 된 사실 누설 금지. -/
abbrev confidentiality (current former learnedAtWork justified disclosed : Prop) : Prop :=
  (current ∨ former) ∧ learnedAtWork ∧ ¬justified → ¬disclosed

/-- 제10조제1항. 초ㆍ중등학교장의 진로심리검사 제공 권한. -/
abbrev testing (primaryHead secondaryHead mayProvide : Prop) : Prop :=
  primaryHead ∨ secondaryHead → mayProvide

/-- 제11조제1항. 초ㆍ중등학교장의 진로상담 제공 의무. -/
abbrev counseling (primaryHead secondaryHead provided : Prop) : Prop :=
  primaryHead ∨ secondaryHead → provided

/-- 제14조제1항. 진로교육을 실시할 수 있는 대학의 범위. -/
abbrev institutions (university industrialUniversity juniorCollege : Prop) : Prop :=
  university ∨ industrialUniversity ∨ juniorCollege

end KoreanLaw.CareerEducation
