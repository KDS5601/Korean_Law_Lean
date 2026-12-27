import KoreanLaw.Core

/-! 한국과학우주청소년단 육성에 관한 법률 -/

namespace KoreanLaw.SpaceYouth

/-- 제8조. 과학청소년단의 결산ㆍ사업실적 보고. 다음 연도 월 기준. -/
abbrev reports (annualSettlement performanceReport toSpaceAdministrator : Prop) (month : Nat) : Prop
    :=
  annualSettlement ∧ performanceReport ∧ toSpaceAdministrator ∧ month ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 수익사업의 정지명령 중 ‘6개월 이내’. -/
abbrev bound6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount11p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.SpaceYouth
