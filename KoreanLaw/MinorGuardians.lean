import KoreanLaw.Core

/-! 보호시설에 있는 미성년자의 후견 직무에 관한 법률 -/

namespace KoreanLaw.MinorGuardians

/-- 제3조제1항. 국가나 지방자치단체가 설치ㆍ운영하는 보호시설에 있는 미성년 고아의 후견. -/
abbrev facilityHeadGuardian (publicFacility minor orphan headIsGuardian : Prop) : Prop :=
  publicFacility ∧ minor ∧ orphan → headIsGuardian

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조. 후견인의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.MinorGuardians
