import KoreanLaw.Core

/-! 한국청소년연맹 육성에 관한 법률 -/

namespace KoreanLaw.YouthFederation

/-- 제8조제1항. 한국청소년연맹의 결산ㆍ실적 보고. 다음 해 월 기준. -/
abbrev reports (annualSettlement performanceReport toMinister : Prop) (month : Nat) : Prop :=
  annualSettlement ∧ performanceReport ∧ toMinister ∧ month = 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount11p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.YouthFederation
