import KoreanLaw.Core

/-! 특정경제범죄 가중처벌 등에 관한 법률 -/

namespace KoreanLaw.EconomicCrimes

/-- 제4조제2항. 제2호의 재산국외도피 가중처벌 금액 구간(원)과 유기징역 하한. -/
abbrev middleBand (won prisonYears : Nat) : Prop :=
  500000000 ≤ won ∧ won < 5000000000 ∧ 5 ≤ prisonYears

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 특정재산범죄의 가중처벌 중 ‘5억원 이상’(원 단위). -/
abbrev amount3p1 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제3조제1항제1호. 특정재산범죄의 가중처벌 중 ‘5년 이상’. -/
abbrev bound3p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제3조제1항제1호. 특정재산범죄의 가중처벌 중 ‘50억원 이상’(원 단위). -/
abbrev amount3p1i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제3조제1항제2호. 특정재산범죄의 가중처벌 중 ‘3년 이상’. -/
abbrev bound3p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제3조제1항제2호. 특정재산범죄의 가중처벌 중 ‘5억원 이상’(원 단위). -/
abbrev amount3p1i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제3조제1항제2호. 특정재산범죄의 가중처벌 중 ‘50억원 미만’(원 단위). -/
abbrev amount3p1i2n2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제4조제1항. 재산국외도피의 죄 중 ‘1년 이상’. -/
abbrev bound4p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제4조제1항. 재산국외도피의 죄 중 ‘2배 이상 10배 이하’. -/
abbrev bound4p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 10

/-- 제4조제2항. 재산국외도피의 죄 중 ‘5억원 이상’(원 단위). -/
abbrev amount4p2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제4조제2항제1호. 재산국외도피의 죄 중 ‘10년 이상’. -/
abbrev bound4p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제4조제2항제1호. 재산국외도피의 죄 중 ‘50억원 이상’(원 단위). -/
abbrev amount4p2i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제4조제2항제2호. 재산국외도피의 죄 중 ‘5년 이상’. -/
abbrev bound4p2i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제4조제2항제2호. 재산국외도피의 죄 중 ‘5억원 이상’(원 단위). -/
abbrev amount4p2i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제4조제2항제2호. 재산국외도피의 죄 중 ‘50억원 미만’(원 단위). -/
abbrev amount4p2i2n2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제5조제1항. 수재 등의 죄 중 ‘5년 이하’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제5조제1항. 수재 등의 죄 중 ‘10년 이하’. -/
abbrev bound5p1n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제5조제4항. 수재 등의 죄 중 ‘3천만원 이상’(원 단위). -/
abbrev amount5p4 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제5조제4항제1호. 수재 등의 죄 중 ‘10년 이상’. -/
abbrev bound5p4i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조제4항제1호. 수재 등의 죄 중 ‘1억원 이상’(원 단위). -/
abbrev amount5p4i1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제5조제4항제2호. 수재 등의 죄 중 ‘7년 이상’. -/
abbrev bound5p4i2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제5조제4항제2호. 수재 등의 죄 중 ‘5천만원 이상’(원 단위). -/
abbrev amount5p4i2 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제5조제4항제2호. 수재 등의 죄 중 ‘1억원 미만’(원 단위). -/
abbrev amount5p4i2n2 (won : Nat) : Prop :=
  won < 100000000

/-- 제5조제4항제3호. 수재 등의 죄 중 ‘5년 이상’. -/
abbrev bound5p4i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조제4항제3호. 수재 등의 죄 중 ‘3천만원 이상’(원 단위). -/
abbrev amount5p4i3 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제5조제4항제3호. 수재 등의 죄 중 ‘5천만원 미만’(원 단위). -/
abbrev amount5p4i3n2 (won : Nat) : Prop :=
  won < 50000000

/-- 제5조제5항. 수재 등의 죄 중 ‘2배 이상 5배 이하’. -/
abbrev bound5p5 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제6조제1항. 증재 등의 죄 중 ‘5년 이하’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제6조제1항. 증재 등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount6p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제7조. 알선수재의 죄 중 ‘5년 이하’. -/
abbrev bound7 (years : Nat) : Prop :=
  years ≤ 5

/-- 제7조. 알선수재의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount7 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제8조. 사금융 알선 등의 죄 중 ‘7년 이하’. -/
abbrev bound8 (years : Nat) : Prop :=
  years ≤ 7

/-- 제8조. 사금융 알선 등의 죄 중 ‘7천만원 이하’(원 단위). -/
abbrev amount8 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제9조제1항. 저축 관련 부당행위의 죄 중 ‘5년 이하’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제9조제1항. 저축 관련 부당행위의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount9p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제11조제1항. 무인가 단기금융업의 가중처벌 중 ‘1억원 이상’(원 단위). -/
abbrev amount11p1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제11조제1항제1호. 무인가 단기금융업의 가중처벌 중 ‘3년 이상’. -/
abbrev bound11p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제1항제1호. 무인가 단기금융업의 가중처벌 중 ‘10억원 이상’(원 단위). -/
abbrev amount11p1i1 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제11조제1항제2호. 무인가 단기금융업의 가중처벌 중 ‘1년 이상’. -/
abbrev bound11p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조제1항제2호. 무인가 단기금융업의 가중처벌 중 ‘1억원 이상’(원 단위). -/
abbrev amount11p1i2 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제11조제1항제2호. 무인가 단기금융업의 가중처벌 중 ‘10억원 미만’(원 단위). -/
abbrev amount11p1i2n2 (won : Nat) : Prop :=
  won < 1000000000

/-- 제11조제2항. 무인가 단기금융업의 가중처벌 중 ‘100분의 10 이상’. -/
abbrev ratio11p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제12조제3항. 보고의무 등 중 ‘100만원 이하’(원 단위). -/
abbrev amount12p3 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제12조제4항. 보고의무 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount12p4 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제14조제6항. 일정 기간의 취업제한 및 인가ㆍ허가 금지 등 중 ‘1년 이하’. -/
abbrev bound14p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조제6항. 일정 기간의 취업제한 및 인가ㆍ허가 금지 등 중 ‘500만원 이하’(원 단위). -/
abbrev amount14p6 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.EconomicCrimes
