import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 특정경제범죄 가중처벌 등에 관한 법률 -/

namespace KoreanLaw.EconomicCrimes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .economicCrimes :=
  ⟨"금융회사등", "제2조제1호", "“금융회사등”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「한국은행법」에 따른 한국은행, 「금융위원회의 설치 등에 관한 법률」에 따른 금융감독원 및 「은행법」이나 그 밖의 법률에 따른 은행\n나. 「자본시장과 금융투자업에 관한 법률」에 따른 투자매매업자, 투자중개업자, 집합투자업자, 신탁업자, 증권금융회사 및 종합금융회사\n다. 「상호저축은행법」에 따른 상호저축은행과 그 중앙회\n라. 「농업협동조합법」에 따른 조합과 농협은행\n마. 「수산업협동조합법」에 따른 조합과 수협은행\n바. 「신용협동조합법」에 따른 신용협동조합과 그 중앙회\n사. 「새마을금고법」에 따른 새마을금고와 그 연합회\n아. 「보험업법」에 따른 보험업을 경영하는 자\n자. 「신용보증기금법」에 따른 신용보증기금\n차. 「기술보증기금법」에 따른 기술보증기금\n카. 그 밖에 가목부터 차목까지의 기관과 같거나 유사한 업무를 하는 기관으로서 대통령령으로 정하는 기관"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«저축» : LegalTerm .economicCrimes :=
  ⟨"저축", "제2조제2호", "“저축”이란 다음 각 목의 어느 하나에 해당하는 것을 금융회사등에 예입(預入), 납입(納入) 또는 신탁(信託)하거나 금융회사등으로부터 수령(受領) 또는 매입(買入)하는 것을 말한다.\n가. 예금, 적금, 부금(賦金), 계금(계金) 및 신탁재산\n나. 주식, 채권, 수익증권, 어음, 수표 및 채무증서\n다. 보험료\n라. 그 밖에 가목부터 다목까지의 규정에 준하는 것으로서 대통령령으로 정하는 것"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대출등» : LegalTerm .economicCrimes :=
  ⟨"대출등", "제2조제3호", "“대출등”이란 금융회사등이 취급하는 대출, 채무의 보증 또는 인수(引受), 급부(給付), 채권 또는 어음의 할인이나 그 밖에 이에 준하는 것으로서 대통령령으로 정하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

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
