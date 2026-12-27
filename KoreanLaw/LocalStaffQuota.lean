import KoreanLaw.Core

/-! 지방자치단체에 두는 국가공무원의 정원에 관한 법률 -/

namespace KoreanLaw.LocalStaffQuota

/-- 제3조. 직급별 정원 및 고위공무원단 정원의 대통령령 위임. -/
abbrev quota (byGrade seniorCivilService quotaByDecree : Prop) : Prop :=
  byGrade ∨ seniorCivilService → quotaByDecree

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2호. 지방자치단체에 두는 국가공무원의 정원의 범위 중 ‘179명 이내’. -/
abbrev bound2i2 (people : Nat) : Prop :=
  people ≤ 179

/-- 제2조제3호. 지방자치단체에 두는 국가공무원의 정원의 범위 중 ‘112명 이내’. -/
abbrev bound2i3 (people : Nat) : Prop :=
  people ≤ 112

end KoreanLaw.LocalStaffQuota
