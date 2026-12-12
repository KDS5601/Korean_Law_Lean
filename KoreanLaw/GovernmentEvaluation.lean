import KoreanLaw.Core

/-! 정부업무평가 기본법 -/

namespace KoreanLaw.GovernmentEvaluation

/-- 제5조제2항. 성과관리전략계획 타당성 검토의 최대 간격. -/
abbrev strategyReview (yearsBetweenReviews : Nat) : Prop := yearsBetweenReviews ≤ 3

/-- 제8조제2항. 정부업무평가기본계획 타당성 검토의 최대 간격. -/
abbrev evaluationReview (yearsBetweenReviews : Nat) : Prop := yearsBetweenReviews ≤ 3

/-- 제8조제2항. 정부업무평가기본계획의 수립 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems8p2
    (item1 : Prop) -- 정부업무 성과관리 및 평가에 관한 정책의 기본방향에 관한 사항
    (item2 : Prop) -- 정부업무평가제도의 발전방향에 관한 기본적인 사항
    (item3 : Prop) -- 정부업무평가와 관련한 연구ㆍ개발에 관한 사항
    (item4 : Prop) -- 각종 평가제도와 평가방법 등의 실효성 확보에 관한 사항
    (item5 : Prop) -- 평가관련 인력의 전문성ㆍ독립성 확보에 관한 사항
    (item6 : Prop) -- 제13조제1항의 규정에 의한 전자통합평가체계(이하 "전자통합평가체계"라 한다)의 구축ㆍ운영 및 개선에 관한 사항
    (item7 : Prop) -- 평가관련 예산ㆍ조직 등의 지원에 관한 사항
    (item8 : Prop) -- 그 밖에 대통령령이 정하는 평가업무의 발전에 관한 주요 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제8조제3항. 연도별 시행계획의 수립 시한. -/
abbrev annualDeadline (month : Nat) : Prop := 1 ≤ month ∧ month ≤ 3

/-- 제10조제1항. 위원회 구성. -/
abbrev commission (members chairs : Nat) : Prop := chairs = 2 ∧ 2 ≤ members ∧ members ≤ 15

/-- 제10조제5항. 위원회의 구성 및 운영의 임기 연수. -/
def termYears10p5 : Nat := 2

/-- 제14조제2항. 중앙행정기관 자체평가위원회의 민간위원 비율. -/
abbrev centralCommittee (total privateMembers : Nat) : Prop :=
  0 < total ∧ privateMembers ≤ total ∧ twoThirds privateMembers total

/-- 제16조제1항. 자체평가계획 제출 시한. -/
abbrev submission (month : Nat) : Prop := 1 ≤ month ∧ month ≤ 4

/-- 제16조제3항. 평가 결과 제출 시한. -/
abbrev report (month : Nat) : Prop := 1 ≤ month ∧ month ≤ 3

/-- 제18조제2항. 지방자치단체 자체평가위원회의 민간위원 비율. -/
abbrev localCommittee (total privateMembers : Nat) : Prop :=
  0 < total ∧ privateMembers ≤ total ∧ twoThirds privateMembers total

end KoreanLaw.GovernmentEvaluation
