import KoreanLaw.Core

/-! 교육공무원법 -/

namespace KoreanLaw.EducationOfficials

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제2조제3항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제3항. 인사위원회의 설치 중 ‘7년 이상’. -/
abbrev bound3p3 (years : Nat) : Prop :=
  years ≥ 7

/-- 제10조의3제1항. 채용의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s3p1 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제10조의3제2항. 채용의 제한 중 ‘3분의 2 이상’. -/
abbrev ratio10s3p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제10조의4. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의4제3호. 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount10s4i3 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제10조의5. 벌금형의 분리 선고 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 교사의 신규채용 등 중 ‘100분의 10 이내’. -/
abbrev ratio11p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제11조제2항. 교사의 신규채용 등 중 ‘10년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제11조의4제3항. 계약제 임용 등 중 ‘15일 이내’. -/
abbrev bound11s4p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제11조의4제5항. 계약제 임용 등 중 ‘15일 이상’. -/
abbrev bound11s4p5 (days : Nat) : Prop :=
  days ≥ 15

/-- 제11조의4제7항. 계약제 임용 등 중 ‘30일 이내’. -/
abbrev bound11s4p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조의6제5항. 양성평등을 위한 임용계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle11s6p5 (years : Nat) : Prop :=
  years = 3

/-- 제11조의6제5항. 양성평등을 위한 임용계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual11s6p5 (years : Nat) : Prop :=
  years = 1

/-- 제11조의6제6항. 양성평등을 위한 임용계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual11s6p6 (years : Nat) : Prop :=
  years = 1

/-- 제11조의6제7항. 양성평등을 위한 임용계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s6p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 경력경쟁채용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제1항제1호. 경력경쟁채용 등 중 ‘2년 이내’. -/
abbrev bound12p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조제1항제2호. 경력경쟁채용 등 중 ‘3년 이상’. -/
abbrev bound12p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제15조제1항. 우수 교육공무원 등의 특별 승진 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제3항. 보직 등 관리의 원칙 중 ‘5년 이상 10년 이하’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≥ 5 ∧ years ≤ 10

/-- 제21조제1항. 전직 등의 제한 중 ‘1년 이내’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제3항. 대학의 장의 임용 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제5항. 대학의 장의 임용 중 ‘3개월 이내’. -/
abbrev bound24p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조의2제1항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의2제4항. 교장 등의 임용 중 ‘4년 미만’. -/
abbrev bound29s2p4 (years : Nat) : Prop :=
  years < 4

/-- 제29조의3제2항. 공모에 따른 교장 임용 등 중 ‘3년 이상’. -/
abbrev bound29s3p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제29조의3제2항. 공모에 따른 교장 임용 등 중 ‘15년 이상’. -/
abbrev bound29s3p2n2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제29조의4제2항. 수석교사의 임용 등 중 ‘4년마다’. -/
abbrev cycle29s4p2 (years : Nat) : Prop :=
  years = 4

/-- 제32조제1항. 기간제교원 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조의2제4항. 장학금 지급 및 의무복무 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제1항. 명예퇴직 중 ‘20년 이상’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제40조제5항. 특별연수 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조의2제2항. 당연퇴직 중 ‘300만원 이상’(원 단위). -/
abbrev amount43s2p2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제44조제1항. 휴직 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 item6 item7 item7s2 item7s3 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제44조제1항제5호. 휴직 중 ‘1년 이상’. -/
abbrev bound44p1i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제44조제1항제7호. 휴직 중 ‘8세 이하’. -/
abbrev bound44p1i7 (age : Nat) : Prop :=
  age ≤ 8

/-- 제44조제1항제7호의2. 휴직 중 ‘19세 미만’. -/
abbrev bound44p1i7s2 (age : Nat) : Prop :=
  age < 19

/-- 제44조제1항제12호. 휴직 중 ‘10년 이상’. -/
abbrev bound44p1i12 (years : Nat) : Prop :=
  years ≥ 10

/-- 제44조의2제1항. 직위해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제1항제1호. 휴직기간 등 중 ‘1년 이내’. -/
abbrev bound45p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조제1항제1호. 휴직기간 등 중 ‘3년 이내’. -/
abbrev bound45p1i1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항제3호. 휴직기간 등 중 ‘3개월 이내’. -/
abbrev bound45p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제45조제1항제4호. 휴직기간 등 중 ‘3년 이내’. -/
abbrev bound45p1i4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항제6호. 휴직기간 등 중 ‘3년 이내’. -/
abbrev bound45p1i6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항제6호의2. 휴직기간 등 중 ‘6개월 이내’. -/
abbrev bound45p1i6s2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제45조제1항제7호. 휴직기간 등 중 ‘3년 이내’. -/
abbrev bound45p1i7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항제8호. 휴직기간 등 중 ‘1년 이내’. -/
abbrev bound45p1i8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조제1항제9호. 휴직기간 등 중 ‘3년 이내’. -/
abbrev bound45p1i9 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제1항제11호. 휴직기간 등 중 ‘1년 이내’. -/
abbrev bound45p1i11 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조제3항. 휴직기간 등 중 ‘2년 이상’. -/
abbrev bound45p3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제52조. 징계사유의 시효에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item5 item6 : Prop) : Prop :=
  item5 ∨ item6

/-- 제52조. 징계사유의 시효에 관한 특례 중 ‘10년 이내’. -/
abbrev bound52 (years : Nat) : Prop :=
  years ≤ 10

/-- 제54조제2항. 지방교육공무원 인사위원회 중 ‘2명 이상’. -/
abbrev bound54p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제54조제3항. 지방교육공무원 인사위원회 중 ‘7년 이상’. -/
abbrev bound54p3 (years : Nat) : Prop :=
  years ≥ 7

/-- 제59조제3항. 지방교육전문직원 인사위원회 중 ‘7년 이상’. -/
abbrev bound59p3 (years : Nat) : Prop :=
  years ≥ 7

/-- 제62조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound62p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제62조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제62조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound62p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount62p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제62조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound62p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount62p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제62조제4항. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount62p4 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제62조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62p4n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.EducationOfficials
