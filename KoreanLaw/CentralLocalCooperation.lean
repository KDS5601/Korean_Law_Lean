import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중앙지방협력회의의 구성 및 운영에 관한 법률 -/

namespace KoreanLaw.CentralLocalCooperation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조제1항. 설치 선언. -/
def «설치».«실무협의회» : Institution .centralLocalCooperation :=
  ⟨"실무협의회", "제6조제1항", .required, "협력회의에 상정할 안건을 사전에 조정하고 의장으로부터 지시받은 사항을 처리하기 위하여 실무협의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 실무협의회 공동위원장 중 시ㆍ도지사 지명 요건. -/
abbrev jointChairs (ministerIncluded nominatedByCouncilHead : Prop) (governors : Nat) : Prop :=
  ministerIncluded ∧ nominatedByCouncilHead ∧ governors = 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항제2호. 실무협의회 중 ‘2명 이상’. -/
abbrev bound6p2i2 (people : Nat) : Prop :=
  people ≥ 2

end KoreanLaw.CentralLocalCooperation
