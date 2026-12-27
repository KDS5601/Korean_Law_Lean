import KoreanLaw.Core

/-! 내란ㆍ외환ㆍ반란 범죄 등의 형사절차에 관한 특례법 -/

namespace KoreanLaw.InsurrectionProcedure

/-- 제7조제3항. 전담재판부의 판사 구성과 보임. -/
abbrev judges (equalPanel allAppointedUnderArticleEight : Prop) (total presiding : Nat) : Prop :=
  total = 3 ∧ presiding = 1 ∧ equalPanel ∧ allAppointedUnderArticleEight

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 적용대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조. 영장전담법관의 보임 중 ‘2명 이상’. -/
abbrev bound6 (people : Nat) : Prop :=
  people ≥ 2

end KoreanLaw.InsurrectionProcedure
