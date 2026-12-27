import KoreanLaw.Core

/-! 특정범죄 가중처벌 등에 관한 법률 -/

namespace KoreanLaw.AggravatedCrimes

/-- 제3조. 공무원 직무에 속한 사항의 알선에 관한 금품ㆍ이익 수수, 요구 또는 약속. -/
abbrev influencePeddling (officialMatterMediation received demanded promised : Prop) : Prop :=
  officialMatterMediation ∧ (received ∨ demanded ∨ promised)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항제1호. 뇌물죄의 가중처벌 중 ‘10년 이상’. -/
abbrev bound2p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제2조제1항제1호. 뇌물죄의 가중처벌 중 ‘1억원 이상’(원 단위). -/
abbrev amount2p1i1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제2조제1항제2호. 뇌물죄의 가중처벌 중 ‘7년 이상’. -/
abbrev bound2p1i2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제2조제1항제2호. 뇌물죄의 가중처벌 중 ‘5천만원 이상’(원 단위). -/
abbrev amount2p1i2 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제2조제1항제2호. 뇌물죄의 가중처벌 중 ‘1억원 미만’(원 단위). -/
abbrev amount2p1i2n2 (won : Nat) : Prop :=
  won < 100000000

/-- 제2조제1항제3호. 뇌물죄의 가중처벌 중 ‘5년 이상’. -/
abbrev bound2p1i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제2조제1항제3호. 뇌물죄의 가중처벌 중 ‘3천만원 이상’(원 단위). -/
abbrev amount2p1i3 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제2조제1항제3호. 뇌물죄의 가중처벌 중 ‘5천만원 미만’(원 단위). -/
abbrev amount2p1i3n2 (won : Nat) : Prop :=
  won < 50000000

/-- 제2조제2항. 뇌물죄의 가중처벌 중 ‘2배 이상 5배 이하’. -/
abbrev bound2p2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제3조. 알선수재 중 ‘5년 이하’. -/
abbrev bound3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제3조. 알선수재 중 ‘1천만원 이하’(원 단위). -/
abbrev amount3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제4조제1항. 뇌물죄 적용대상의 확대 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제1항제1호. 뇌물죄 적용대상의 확대 중 ‘2분의 1 이상’. -/
abbrev ratio4p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제4조제1항제1호. 뇌물죄 적용대상의 확대 중 ‘2분의 1 이상’. -/
abbrev ratio4p1i1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제4조의2제1항. 체포ㆍ감금 등의 가중처벌 중 ‘1년 이상’. -/
abbrev bound4s2p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제4조의2제2항. 체포ㆍ감금 등의 가중처벌 중 ‘3년 이상’. -/
abbrev bound4s2p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제4조의3. 공무상 비밀누설의 가중처벌 중 ‘5년 이하’. -/
abbrev bound4s3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제4조의3. 공무상 비밀누설의 가중처벌 중 ‘500만원 이하’(원 단위). -/
abbrev amount4s3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제5조제1호. 국고 등 손실 중 ‘5년 이상’. -/
abbrev bound5i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조제1호. 국고 등 손실 중 ‘5억원 이상’(원 단위). -/
abbrev amount5i1 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제5조제2호. 국고 등 손실 중 ‘3년 이상’. -/
abbrev bound5i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제5조제2호. 국고 등 손실 중 ‘1억원 이상’(원 단위). -/
abbrev amount5i2 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제5조제2호. 국고 등 손실 중 ‘5억원 미만’(원 단위). -/
abbrev amount5i2n2 (won : Nat) : Prop :=
  won < 500000000

/-- 제5조의2제1항. 약취ㆍ유인죄의 가중처벌 중 ‘13세 미만’. -/
abbrev bound5s2p1 (age : Nat) : Prop :=
  age < 13

/-- 제5조의2제1항제1호. 약취ㆍ유인죄의 가중처벌 중 ‘5년 이상’. -/
abbrev bound5s2p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조의2제1항제2호. 약취ㆍ유인죄의 가중처벌 중 ‘7년 이상’. -/
abbrev bound5s2p1i2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제5조의2제2항. 약취ㆍ유인죄의 가중처벌 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조의2제2항. 약취ㆍ유인죄의 가중처벌 중 ‘13세 미만’. -/
abbrev bound5s2p2 (age : Nat) : Prop :=
  age < 13

/-- 제5조의2제2항제1호. 약취ㆍ유인죄의 가중처벌 중 ‘10년 이상’. -/
abbrev bound5s2p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조의2제2항제3호. 약취ㆍ유인죄의 가중처벌 중 ‘5년 이상’. -/
abbrev bound5s2p2i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조의2제2항제4호. 약취ㆍ유인죄의 가중처벌 중 ‘7년 이상’. -/
abbrev bound5s2p2i4 (years : Nat) : Prop :=
  years ≥ 7

/-- 제5조의2제3항. 약취ㆍ유인죄의 가중처벌 중 ‘5년 이상’. -/
abbrev bound5s2p3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조의2제7항. 약취ㆍ유인죄의 가중처벌 중 ‘3년 이상 25년 이하’. -/
abbrev bound5s2p7 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 25

/-- 제5조의2제8항. 약취ㆍ유인죄의 가중처벌 중 ‘1년 이상 10년 이하’. -/
abbrev bound5s2p8 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제5조의3제1항제1호. 도주차량 운전자의 가중처벌 중 ‘5년 이상’. -/
abbrev bound5s3p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조의3제1항제2호. 도주차량 운전자의 가중처벌 중 ‘1년 이상’. -/
abbrev bound5s3p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제5조의3제1항제2호. 도주차량 운전자의 가중처벌 중 ‘500만원 이상’(원 단위). -/
abbrev amount5s3p1i2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제5조의3제1항제2호. 도주차량 운전자의 가중처벌 중 ‘3천만원 이하’(원 단위). -/
abbrev amount5s3p1i2n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제5조의3제2항제1호. 도주차량 운전자의 가중처벌 중 ‘5년 이상’. -/
abbrev bound5s3p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조의3제2항제2호. 도주차량 운전자의 가중처벌 중 ‘3년 이상’. -/
abbrev bound5s3p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제5조의4제2항. 상습 강도ㆍ절도죄 등의 가중처벌 중 ‘5명 이상’. -/
abbrev bound5s4p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제5조의4제2항. 상습 강도ㆍ절도죄 등의 가중처벌 중 ‘2년 이상 20년 이하’. -/
abbrev bound5s4p2n2 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 20

/-- 제5조의4제5항제1호. 상습 강도ㆍ절도죄 등의 가중처벌 중 ‘2년 이상 20년 이하’. -/
abbrev bound5s4p5i1 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 20

/-- 제5조의4제5항제2호. 상습 강도ㆍ절도죄 등의 가중처벌 중 ‘10년 이상’. -/
abbrev bound5s4p5i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조의4제5항제3호. 상습 강도ㆍ절도죄 등의 가중처벌 중 ‘2년 이상 20년 이하’. -/
abbrev bound5s4p5i3 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 20

/-- 제5조의4제6항. 상습 강도ㆍ절도죄 등의 가중처벌 중 ‘3년 이내’. -/
abbrev bound5s4p6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제5조의4제6항. 상습 강도ㆍ절도죄 등의 가중처벌 중 ‘3년 이상 25년 이하’. -/
abbrev bound5s4p6n2 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 25

/-- 제5조의5. 강도상해 등 재범자의 가중처벌 중 ‘10년 이상’. -/
abbrev bound5s5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조의9제1항. 보복범죄의 가중처벌 등 중 ‘10년 이상’. -/
abbrev bound5s9p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조의9제2항. 보복범죄의 가중처벌 등 중 ‘1년 이상’. -/
abbrev bound5s9p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제5조의9제3항. 보복범죄의 가중처벌 등 중 ‘3년 이상’. -/
abbrev bound5s9p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제5조의9제4항. 보복범죄의 가중처벌 등 중 ‘3년 이하’. -/
abbrev bound5s9p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제5조의9제4항. 보복범죄의 가중처벌 등 중 ‘300만원 이하’(원 단위). -/
abbrev amount5s9p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제5조의10제1항. 운행 중인 자동차 운전자에 대한 폭행 등의 가중처벌 중 ‘5년 이하’. -/
abbrev bound5s10p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제5조의10제1항. 운행 중인 자동차 운전자에 대한 폭행 등의 가중처벌 중 ‘2천만원 이하’(원 단위). -/
abbrev amount5s10p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제5조의10제2항. 운행 중인 자동차 운전자에 대한 폭행 등의 가중처벌 중 ‘3년 이상’. -/
abbrev bound5s10p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제5조의10제2항. 운행 중인 자동차 운전자에 대한 폭행 등의 가중처벌 중 ‘5년 이상’. -/
abbrev bound5s10p2n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조의11제1항. 위험운전 등 치사상 중 ‘1년 이상 15년 이하’. -/
abbrev bound5s11p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 15

/-- 제5조의11제1항. 위험운전 등 치사상 중 ‘3년 이상’. -/
abbrev bound5s11p1n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제5조의11제1항. 위험운전 등 치사상 중 ‘1천만원 이상’(원 단위). -/
abbrev amount5s11p1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제5조의11제1항. 위험운전 등 치사상 중 ‘3천만원 이하’(원 단위). -/
abbrev amount5s11p1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제5조의11제2항. 위험운전 등 치사상 중 ‘1년 이상 15년 이하’. -/
abbrev bound5s11p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 15

/-- 제5조의11제2항. 위험운전 등 치사상 중 ‘3년 이상’. -/
abbrev bound5s11p2n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제5조의11제2항. 위험운전 등 치사상 중 ‘1천만원 이상’(원 단위). -/
abbrev amount5s11p2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제5조의11제2항. 위험운전 등 치사상 중 ‘3천만원 이하’(원 단위). -/
abbrev amount5s11p2n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제5조의12제1호. 도주선박의 선장 또는 승무원에 대한 가중처벌 중 ‘5년 이상’. -/
abbrev bound5s12i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제5조의12제2호. 도주선박의 선장 또는 승무원에 대한 가중처벌 중 ‘1년 이상’. -/
abbrev bound5s12i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제5조의12제2호. 도주선박의 선장 또는 승무원에 대한 가중처벌 중 ‘1천만원 이상’(원 단위). -/
abbrev amount5s12i2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제5조의12제2호. 도주선박의 선장 또는 승무원에 대한 가중처벌 중 ‘1억원 이하’(원 단위). -/
abbrev amount5s12i2n2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제5조의13. 어린이 보호구역에서 어린이 치사상의 가중처벌 중 ‘13세 미만’. -/
abbrev bound5s13 (age : Nat) : Prop :=
  age < 13

/-- 제5조의13제1호. 어린이 보호구역에서 어린이 치사상의 가중처벌 중 ‘3년 이상’. -/
abbrev bound5s13i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제5조의13제2호. 어린이 보호구역에서 어린이 치사상의 가중처벌 중 ‘1년 이상 15년 이하’. -/
abbrev bound5s13i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 15

/-- 제5조의13제2호. 어린이 보호구역에서 어린이 치사상의 가중처벌 중 ‘500만원 이상’(원 단위). -/
abbrev amount5s13i2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제5조의13제2호. 어린이 보호구역에서 어린이 치사상의 가중처벌 중 ‘3천만원 이하’(원 단위). -/
abbrev amount5s13i2n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제6조제1항제1호. 「관세법」 위반행위의 가중처벌 중 ‘7년 이상’. -/
abbrev bound6p1i1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제6조제1항제1호. 「관세법」 위반행위의 가중처벌 중 ‘1억원 이상’(원 단위). -/
abbrev amount6p1i1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제6조제1항제2호. 「관세법」 위반행위의 가중처벌 중 ‘3년 이상’. -/
abbrev bound6p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제6조제1항제2호. 「관세법」 위반행위의 가중처벌 중 ‘3천만원 이상’(원 단위). -/
abbrev amount6p1i2 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제6조제1항제2호. 「관세법」 위반행위의 가중처벌 중 ‘1억원 미만’(원 단위). -/
abbrev amount6p1i2n2 (won : Nat) : Prop :=
  won < 100000000

/-- 제6조제2항제1호. 「관세법」 위반행위의 가중처벌 중 ‘5년 이상’. -/
abbrev bound6p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제2항제1호. 「관세법」 위반행위의 가중처벌 중 ‘5억원 이상’(원 단위). -/
abbrev amount6p2i1 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제6조제2항제2호. 「관세법」 위반행위의 가중처벌 중 ‘3년 이상’. -/
abbrev bound6p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제6조제2항제2호. 「관세법」 위반행위의 가중처벌 중 ‘2억원 이상’(원 단위). -/
abbrev amount6p2i2 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제6조제2항제2호. 「관세법」 위반행위의 가중처벌 중 ‘5억원 미만’(원 단위). -/
abbrev amount6p2i2n2 (won : Nat) : Prop :=
  won < 500000000

/-- 제6조제3항. 「관세법」 위반행위의 가중처벌 중 ‘1년 이상’. -/
abbrev bound6p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제6조제3항. 「관세법」 위반행위의 가중처벌 중 ‘5억원 이상’(원 단위). -/
abbrev amount6p3 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제6조제4항제1호. 「관세법」 위반행위의 가중처벌 중 ‘5년 이상’. -/
abbrev bound6p4i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제4항제1호. 「관세법」 위반행위의 가중처벌 중 ‘2억원 이상’(원 단위). -/
abbrev amount6p4i1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제6조제4항제2호. 「관세법」 위반행위의 가중처벌 중 ‘3년 이상’. -/
abbrev bound6p4i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제6조제4항제2호. 「관세법」 위반행위의 가중처벌 중 ‘5천만원 이상’(원 단위). -/
abbrev amount6p4i2 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제6조제4항제2호. 「관세법」 위반행위의 가중처벌 중 ‘2억원 미만’(원 단위). -/
abbrev amount6p4i2n2 (won : Nat) : Prop :=
  won < 200000000

/-- 제6조제5항제1호. 「관세법」 위반행위의 가중처벌 중 ‘3년 이상’. -/
abbrev bound6p5i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제6조제5항제1호. 「관세법」 위반행위의 가중처벌 중 ‘5억원 이상’(원 단위). -/
abbrev amount6p5i1 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제6조제5항제2호. 「관세법」 위반행위의 가중처벌 중 ‘1년 이상’. -/
abbrev bound6p5i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제6조제5항제2호. 「관세법」 위반행위의 가중처벌 중 ‘2억원 이상’(원 단위). -/
abbrev amount6p5i2 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제6조제5항제2호. 「관세법」 위반행위의 가중처벌 중 ‘5억원 미만’(원 단위). -/
abbrev amount6p5i2n2 (won : Nat) : Prop :=
  won < 500000000

/-- 제6조제6항제1호. 「관세법」 위반행위의 가중처벌 중 ‘2배 이상 10배 이하’. -/
abbrev bound6p6i1 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 10

/-- 제6조제6항제4호. 「관세법」 위반행위의 가중처벌 중 ‘2배 이상 10배 이하’. -/
abbrev bound6p6i4 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 10

/-- 제6조제9항. 「관세법」 위반행위의 가중처벌 중 ‘10년 이상’. -/
abbrev bound6p9 (years : Nat) : Prop :=
  years ≥ 10

/-- 제8조제1항제1호. 조세 포탈의 가중처벌 중 ‘5년 이상’. -/
abbrev bound8p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제8조제1항제1호. 조세 포탈의 가중처벌 중 ‘10억원 이상’(원 단위). -/
abbrev amount8p1i1 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제8조제1항제2호. 조세 포탈의 가중처벌 중 ‘3년 이상’. -/
abbrev bound8p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제8조제1항제2호. 조세 포탈의 가중처벌 중 ‘5억원 이상’(원 단위). -/
abbrev amount8p1i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제8조제1항제2호. 조세 포탈의 가중처벌 중 ‘10억원 미만’(원 단위). -/
abbrev amount8p1i2n2 (won : Nat) : Prop :=
  won < 1000000000

/-- 제8조제2항. 조세 포탈의 가중처벌 중 ‘2배 이상 5배 이하’. -/
abbrev bound8p2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제8조의2제1항제1호. 세금계산서 교부의무 위반 등의 가중처벌 중 ‘3년 이상’. -/
abbrev bound8s2p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제8조의2제1항제1호. 세금계산서 교부의무 위반 등의 가중처벌 중 ‘50억원 이상’(원 단위). -/
abbrev amount8s2p1i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제8조의2제1항제2호. 세금계산서 교부의무 위반 등의 가중처벌 중 ‘1년 이상’. -/
abbrev bound8s2p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조의2제1항제2호. 세금계산서 교부의무 위반 등의 가중처벌 중 ‘30억원 이상’(원 단위). -/
abbrev amount8s2p1i2 (won : Nat) : Prop :=
  won ≥ 3000000000

/-- 제8조의2제1항제2호. 세금계산서 교부의무 위반 등의 가중처벌 중 ‘50억원 미만’(원 단위). -/
abbrev amount8s2p1i2n2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제8조의2제2항. 세금계산서 교부의무 위반 등의 가중처벌 중 ‘2배 이상 5배 이하’. -/
abbrev bound8s2p2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제9조제1항제1호. 「산림자원의 조성 및 관리에 관한 법률」 등 위반행위의 가중처벌 중 ‘3년 이상 25년 이하’. -/
abbrev bound9p1i1 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 25

/-- 제9조제1항제1호. 「산림자원의 조성 및 관리에 관한 법률」 등 위반행위의 가중처벌 중 ‘1억원 이상’(원 단위). -/
abbrev amount9p1i1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제9조제1항제2호. 「산림자원의 조성 및 관리에 관한 법률」 등 위반행위의 가중처벌 중 ‘2년 이상 20년 이하’. -/
abbrev bound9p1i2 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 20

/-- 제9조제1항제2호. 「산림자원의 조성 및 관리에 관한 법률」 등 위반행위의 가중처벌 중 ‘1천만원 이상’(원 단위). -/
abbrev amount9p1i2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제9조제1항제2호. 「산림자원의 조성 및 관리에 관한 법률」 등 위반행위의 가중처벌 중 ‘1억원 미만’(원 단위). -/
abbrev amount9p1i2n2 (won : Nat) : Prop :=
  won < 100000000

/-- 제11조제1항제1호. 마약사범 등의 가중처벌 중 ‘10년 이상’. -/
abbrev bound11p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제11조제1항제1호. 마약사범 등의 가중처벌 중 ‘5천만원 이상’(원 단위). -/
abbrev amount11p1i1 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제11조제1항제2호. 마약사범 등의 가중처벌 중 ‘7년 이상’. -/
abbrev bound11p1i2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제11조제1항제2호. 마약사범 등의 가중처벌 중 ‘500만원 이상’(원 단위). -/
abbrev amount11p1i2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제11조제1항제2호. 마약사범 등의 가중처벌 중 ‘5천만원 미만’(원 단위). -/
abbrev amount11p1i2n2 (won : Nat) : Prop :=
  won < 50000000

/-- 제11조제2항제1호. 마약사범 등의 가중처벌 중 ‘7년 이상’. -/
abbrev bound11p2i1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제11조제2항제1호. 마약사범 등의 가중처벌 중 ‘5천만원 이상’(원 단위). -/
abbrev amount11p2i1 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제11조제2항제2호. 마약사범 등의 가중처벌 중 ‘3년 이상’. -/
abbrev bound11p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제2항제2호. 마약사범 등의 가중처벌 중 ‘500만원 이상’(원 단위). -/
abbrev amount11p2i2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제11조제2항제2호. 마약사범 등의 가중처벌 중 ‘5천만원 미만’(원 단위). -/
abbrev amount11p2i2n2 (won : Nat) : Prop :=
  won < 50000000

/-- 제12조제1호. 외국인을 위한 탈법행위 중 ‘10년 이상’. -/
abbrev bound12i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제12조제1호. 외국인을 위한 탈법행위 중 ‘1억원 이상’(원 단위). -/
abbrev amount12i1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제12조제2호. 외국인을 위한 탈법행위 중 ‘3년 이상’. -/
abbrev bound12i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제12조제2호. 외국인을 위한 탈법행위 중 ‘1억원 미만’(원 단위). -/
abbrev amount12i2 (won : Nat) : Prop :=
  won < 100000000

/-- 제14조. 무고죄 중 ‘3년 이상’. -/
abbrev bound14 (years : Nat) : Prop :=
  years ≥ 3

/-- 제15조. 특수직무유기 중 ‘1년 이상’. -/
abbrev bound15 (years : Nat) : Prop :=
  years ≥ 1

end KoreanLaw.AggravatedCrimes
