import KoreanLaw.Core

/-! 한국해양소년단연맹 육성에 관한 법률 -/

namespace KoreanLaw.SeaScouts

/-- 제9조. 해양수산부장관에게 결산보고서 제출. 다음 연도 월 기준. -/
abbrev reports (annualSettlement performanceAttached toMinister : Prop) (month : Nat) : Prop :=
  annualSettlement ∧ performanceAttached ∧ toMinister ∧ month ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 수익사업의 정지명령 중 ‘6개월 이내’. -/
abbrev bound7p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount12 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SeaScouts
