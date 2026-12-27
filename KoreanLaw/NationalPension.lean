import KoreanLaw.Core

/-! 국민연금법 -/

namespace KoreanLaw.NationalPension

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항제4호. ‘평균소득월액’의 정의 중 ‘매년’의 주기. -/
abbrev annual3p1i4 (years : Nat) : Prop :=
  years = 1

/-- 제3조제1항제19호. ‘가입대상기간’의 정의 중 ‘18세 미만’. -/
abbrev bound3p1i19 (age : Nat) : Prop :=
  age < 18

/-- 제3조제1항제19호. ‘가입대상기간’의 정의 중 ‘18세 미만’. -/
abbrev bound3p1i19n2 (age : Nat) : Prop :=
  age < 18

/-- 제4조제2항. 국민연금 재정 계산 및 장기재정균형 유지 중 ‘5년마다’. -/
abbrev cycle4p2 (years : Nat) : Prop :=
  years = 5

/-- 제6조. 가입 대상 중 ‘18세 이상 60세 미만’. -/
abbrev bound6 (age : Nat) : Prop :=
  age ≥ 18 ∧ age < 60

/-- 제8조제1항. 사업장가입자 중 ‘18세 이상 60세 미만’. -/
abbrev bound8p1 (age : Nat) : Prop :=
  age ≥ 18 ∧ age < 60

/-- 제8조제2항. 사업장가입자 중 ‘18세 미만’. -/
abbrev bound8p2 (age : Nat) : Prop :=
  age < 18

/-- 제9조. 지역가입자 중 ‘18세 이상 60세 미만’. -/
abbrev bound9 (age : Nat) : Prop :=
  age ≥ 18 ∧ age < 60

/-- 제10조제1항. 임의가입자 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 임의가입자 중 ‘18세 이상 60세 미만’. -/
abbrev bound10p1 (age : Nat) : Prop :=
  age ≥ 18 ∧ age < 60

/-- 제11조제1항. 가입자 자격의 취득 시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 가입자 자격의 취득 시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 가입자 자격의 상실 시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제2항. 가입자 자격의 상실 시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제3항. 가입자 자격의 상실 시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조제1항. 임의계속가입자 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항제2호. 임의계속가입자 중 ‘5분의 3 이상’. -/
abbrev ratio13p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 3 * base

/-- 제13조제3항. 임의계속가입자 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 국민연금 가입기간의 계산 중 ‘1개월 미만’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months < 1

/-- 제17조제3항제1호. 국민연금 가입기간의 계산 중 ‘1개월 미만’. -/
abbrev bound17p3i1 (months : Nat) : Prop :=
  months < 1

/-- 제18조제1항. 군 복무기간에 대한 가입기간 추가 산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제2항. 군 복무기간에 대한 가입기간 추가 산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항제3호. 출산에 대한 가입기간 추가 산입 중 ‘3명 이상’. -/
abbrev bound19p1i3 (people : Nat) : Prop :=
  people ≥ 3

/-- 제19조의2제1항. 실업에 대한 가입기간 추가 산입 중 각 호의 결합(모두). -/
abbrev allItems19s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제23조제4항. 가입자 등에 대한 통지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항. 임원 중 ‘4명 이내’. -/
abbrev bound30p1 (people : Nat) : Prop :=
  people ≤ 4

/-- 제35조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제2항. 임원의 당연퇴임ㆍ해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조제1항. 기본연금액 중 ‘1년 미만’. -/
abbrev bound51p1 (years : Nat) : Prop :=
  years < 1

/-- 제51조제1항제2호. 기본연금액 중 ‘매년’의 주기. -/
abbrev annual51p1i2 (years : Nat) : Prop :=
  years = 1

/-- 제52조제3항. 부양가족연금액 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제4항. 부양가족연금액 중 ‘2명 이상’. -/
abbrev bound52p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제52조제5항. 부양가족연금액 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p5 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제52조의2. 부양가족연금액 및 유족연금 지급 대상의 장애 인정기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제2항. 미지급 급여 중 ‘2명 이상’. -/
abbrev bound55p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제55조제3항. 미지급 급여 중 ‘5년 이내’. -/
abbrev bound55p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제56조제2항. 중복급여의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제1항. 급여의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제59조제2항. 미납금의 공제 지급 중 ‘20일 이상’. -/
abbrev bound59p2 (days : Nat) : Prop :=
  days ≥ 20

/-- 제61조제1항. 노령연금 수급권자 중 ‘10년 이상’. -/
abbrev bound61p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제61조제2항. 노령연금 수급권자 중 ‘10년 이상’. -/
abbrev bound61p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제61조제2항. 노령연금 수급권자 중 ‘55세 이상’. -/
abbrev bound61p2n2 (age : Nat) : Prop :=
  age ≥ 55

/-- 제62조제1항. 지급의 연기에 따른 가산 중 ‘60세 이상 65세 미만’. -/
abbrev bound62p1 (age : Nat) : Prop :=
  age ≥ 60 ∧ age < 65

/-- 제62조제1항. 지급의 연기에 따른 가산 중 ‘55세 이상 60세 미만’. -/
abbrev bound62p1n2 (age : Nat) : Prop :=
  age ≥ 55 ∧ age < 60

/-- 제62조제2항. 지급의 연기에 따른 가산 중 ‘1개월마다’. -/
abbrev cycle62p2 (months : Nat) : Prop :=
  months = 1

/-- 제62조제3항. 지급의 연기에 따른 가산 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제62조제4항제2호. 지급의 연기에 따른 가산 중 ‘1개월마다’. -/
abbrev cycle62p4i2 (months : Nat) : Prop :=
  months = 1

/-- 제63조제1항제1호. 노령연금액 중 ‘20년 이상’. -/
abbrev bound63p1i1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제63조제1항제2호. 노령연금액 중 ‘10년 이상 20년 미만’. -/
abbrev bound63p1i2 (years : Nat) : Prop :=
  years ≥ 10 ∧ years < 20

/-- 제63조제1항제2호. 노령연금액 중 ‘1년 미만’. -/
abbrev bound63p1i2n2 (years : Nat) : Prop :=
  years < 1

/-- 제63조제2항. 노령연금액 중 ‘1개월마다’. -/
abbrev cycle63p2 (months : Nat) : Prop :=
  months = 1

/-- 제63조의2. 소득활동에 따른 노령연금액 중 ‘60세 이상 65세 미만’. -/
abbrev bound63s2 (age : Nat) : Prop :=
  age ≥ 60 ∧ age < 65

/-- 제63조의2. 소득활동에 따른 노령연금액 중 ‘55세 이상 60세 미만’. -/
abbrev bound63s2n2 (age : Nat) : Prop :=
  age ≥ 55 ∧ age < 60

/-- 제63조의2제3호. 소득활동에 따른 노령연금액 중 ‘200만원 이상’(원 단위). -/
abbrev amount63s2i3 (won : Nat) : Prop :=
  won ≥ 2000000

/-- 제63조의2제3호. 소득활동에 따른 노령연금액 중 ‘300만원 미만’(원 단위). -/
abbrev amount63s2i3n2 (won : Nat) : Prop :=
  won < 3000000

/-- 제63조의2제4호. 소득활동에 따른 노령연금액 중 ‘300만원 이상’(원 단위). -/
abbrev amount63s2i4 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제63조의2제4호. 소득활동에 따른 노령연금액 중 ‘400만원 미만’(원 단위). -/
abbrev amount63s2i4n2 (won : Nat) : Prop :=
  won < 4000000

/-- 제63조의2제5호. 소득활동에 따른 노령연금액 중 ‘400만원 이상’(원 단위). -/
abbrev amount63s2i5 (won : Nat) : Prop :=
  won ≥ 4000000

/-- 제64조제1항. 분할연금 수급권자 등 중 각 호의 결합(모두). -/
abbrev allItems64p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제64조제1항. 분할연금 수급권자 등 중 ‘5년 이상’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제64조제3항. 분할연금 수급권자 등 중 ‘5년 이내’. -/
abbrev bound64p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제64조의3제2항. 분할연금 청구의 특례 중 ‘3년 이내’. -/
abbrev bound64s3p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제66조제1항. 조기노령연금의 지급 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제1항. 조기노령연금의 지급 정지 등 중 ‘60세 미만’. -/
abbrev bound66p1 (age : Nat) : Prop :=
  age < 60

/-- 제66조제2항. 조기노령연금의 지급 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제3항제1호. 조기노령연금의 지급 정지 등 중 ‘1개월마다’. -/
abbrev cycle66p3i1 (months : Nat) : Prop :=
  months = 1

/-- 제67조제1항. 장애연금의 수급권자 중 각 호의 결합(모두). -/
abbrev allItems67p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제67조제3항. 장애연금의 수급권자 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조제4항. 장애연금액의 변경 등 중 ‘60세 이상’. -/
abbrev bound70p4 (age : Nat) : Prop :=
  age ≥ 60

/-- 제72조제1항. 유족연금의 수급권자 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제72조제1항제2호. 유족연금의 수급권자 중 ‘10년 이상’. -/
abbrev bound72p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제72조제1항제3호. 유족연금의 수급권자 중 ‘3분의 1 이상’. -/
abbrev ratio72p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제72조제1항제4호. 유족연금의 수급권자 중 ‘3년 이상’. -/
abbrev bound72p1i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제72조제1항제4호. 유족연금의 수급권자 중 ‘3년 이상’. -/
abbrev bound72p1i4n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제73조제1항제2호. 유족의 범위 등 중 ‘25세 미만’. -/
abbrev bound73p1i2 (age : Nat) : Prop :=
  age < 25

/-- 제73조제1항제3호. 유족의 범위 등 중 ‘60세 이상’. -/
abbrev bound73p1i3 (age : Nat) : Prop :=
  age ≥ 60

/-- 제73조제1항제4호. 유족의 범위 등 중 ‘19세 미만’. -/
abbrev bound73p1i4 (age : Nat) : Prop :=
  age < 19

/-- 제73조제1항제5호. 유족의 범위 등 중 ‘60세 이상’. -/
abbrev bound73p1i5 (age : Nat) : Prop :=
  age ≥ 60

/-- 제73조제3항. 유족의 범위 등 중 ‘2명 이상’. -/
abbrev bound73p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제74조제1호. 유족연금액 중 ‘10년 미만’. -/
abbrev bound74i1 (years : Nat) : Prop :=
  years < 10

/-- 제74조제2호. 유족연금액 중 ‘10년 이상 20년 미만’. -/
abbrev bound74i2 (years : Nat) : Prop :=
  years ≥ 10 ∧ years < 20

/-- 제74조제3호. 유족연금액 중 ‘20년 이상’. -/
abbrev bound74i3 (years : Nat) : Prop :=
  years ≥ 20

/-- 제75조제1항. 유족연금 수급권의 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제76조제1항제2호. 유족연금의 지급 정지 중 ‘25세 미만’. -/
abbrev bound76p1i2 (age : Nat) : Prop :=
  age < 25

/-- 제76조제2항. 유족연금의 지급 정지 중 ‘1년 이상’. -/
abbrev bound76p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제76조제3항. 유족연금의 지급 정지 중 ‘2명 이상’. -/
abbrev bound76p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제76조제3항. 유족연금의 지급 정지 중 ‘1년 이상’. -/
abbrev bound76p3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제76조제9항. 유족연금의 지급 정지 중 ‘1년 이상’. -/
abbrev bound76p9 (years : Nat) : Prop :=
  years ≥ 1

/-- 제77조제1항. 반환일시금 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조제1항제1호. 반환일시금 중 ‘10년 미만’. -/
abbrev bound77p1i1 (years : Nat) : Prop :=
  years < 10

/-- 제79조. 반환일시금 수급권의 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제80조제1항. 사망일시금 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제80조제4항. 사망일시금 중 ‘2명 이상’. -/
abbrev bound80p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제82조제2항. 급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제82조제3항. 급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제86조제1항. 지급의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제86조의2제1항. 소재불명자에 대한 지급의 정지 등 중 ‘1년 이상’. -/
abbrev bound86s2p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제87조. 국고 부담 중 ‘매년’의 주기. -/
abbrev annual87 (years : Nat) : Prop :=
  years = 1

/-- 제90조제3항. 연금보험료의 원천공제 납부 등 중 ‘2명 이상’. -/
abbrev bound90p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제91조제1항. 연금보험료 납부의 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제92조제1항. 연금보험료의 추후 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제92조제1항. 연금보험료의 추후 납부 중 ‘10년 미만’. -/
abbrev bound92p1 (years : Nat) : Prop :=
  years < 10

/-- 제94조. 사업장가입자 및 지역가입자의 연금보험료의 납기 전 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem94 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제95조제2항. 연금보험료 등의 독촉 및 체납처분 중 ‘10일 이상’. -/
abbrev bound95p2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제95조의3제1항. 체납보험료의 분할납부 중 ‘2회 이상’. -/
abbrev bound95s3p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제95조의3제2항. 체납보험료의 분할납부 중 ‘2회 이상’. -/
abbrev bound95s3p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제95조의3제3항. 체납보험료의 분할납부 중 ‘2회 이상’. -/
abbrev bound95s3p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제95조의4제1항. 체납자료의 제공 중 ‘5백만원 이상’(원 단위). -/
abbrev amount95s4p1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제97조의2제1항. 고액ㆍ상습 체납자의 인적사항 공개 중 ‘2천만원 이상’(원 단위). -/
abbrev amount97s2p1 (won : Nat) : Prop :=
  won ≥ 20000000

/-- 제99조. 연금보험료 등의 징수권 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem99 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제100조의3제1항. 사업장가입자에 대한 연금보험료의 지원 중 각 호의 결합(모두). -/
abbrev allItems100s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제100조의4제1항. 지역가입자에 대한 연금보험료의 지원 중 각 호의 결합(모두). -/
abbrev allItems100s4p1 (item2 item3 item4 : Prop) : Prop :=
  item2 ∧ item3 ∧ item4

/-- 제100조의5제1항. 청년에 대한 생애 최초 연금보험료의 지원 등 중 ‘18세 이상 27세 미만’. -/
abbrev bound100s5p1 (age : Nat) : Prop :=
  age ≥ 18 ∧ age < 27

/-- 제100조의5제7항. 청년에 대한 생애 최초 연금보험료의 지원 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation100s5p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제100조의6제1항. 연금보험료 지원금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem100s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제103조제5항. 국민연금기금운용위원회 중 ‘4회 이상’. -/
abbrev bound103p5 (times : Nat) : Prop :=
  times ≥ 4

/-- 제103조제5항. 국민연금기금운용위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes103p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제104조제3항. 국민연금기금운용실무평가위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제104조제3항제2호. 국민연금기금운용실무평가위원회 중 ‘3년 이상’. -/
abbrev bound104p3i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제104조제3항제3호. 국민연금기금운용실무평가위원회 중 ‘3년 이상’. -/
abbrev bound104p3i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제105조제1항. 국민연금기금 운용지침 중 ‘매년’의 주기. -/
abbrev annual105p1 (years : Nat) : Prop :=
  years = 1

/-- 제107조제1항. 기금 운용계획 등 중 ‘매년’의 주기. -/
abbrev annual107p1 (years : Nat) : Prop :=
  years = 1

/-- 제108조제2항. 심사청구 중 ‘90일 이내’. -/
abbrev bound108p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제110조제1항. 재심사청구 중 ‘90일 이내’. -/
abbrev bound110p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제111조제2항. 국민연금재심사위원회 중 ‘20명 이내’. -/
abbrev bound111p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제113조. 연금의 중복급여의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem113 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제117조. 단수의 처리 중 ‘10원 미만’(원 단위). -/
abbrev amount117 (won : Nat) : Prop :=
  won < 10

/-- 제121조제2항. 수급권 변경 등에 관한 신고 중 ‘1개월 이내’. -/
abbrev bound121p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제121조제2항. 수급권 변경 등에 관한 신고 중 ‘1개월 이내’. -/
abbrev bound121p2n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제122조의2제1항. 수급자에 대한 확인조사 중 ‘매년’의 주기. -/
abbrev annual122s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제128조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound128p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제128조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount128p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제128조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound128p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제128조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount128p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제128조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem128p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제128조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound128p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제128조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount128p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제130조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare130 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제131조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem131p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제131조제1항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount131p1 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제131조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem131p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제131조제2항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount131p2 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.NationalPension
