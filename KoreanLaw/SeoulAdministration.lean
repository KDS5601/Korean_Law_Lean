import KoreanLaw.Core

/-! 서울특별시 행정특례에 관한 법률 -/

namespace KoreanLaw.SeoulAdministration

/-- 제4조제1항. 행정안전부장관의 서울시 지방채 발행 승인 여부 결정 전 국무총리 보고. -/
abbrev bondApproval (deciding reportedToPM : Prop) : Prop :=
  deciding → reportedToPM

end KoreanLaw.SeoulAdministration
