import KoreanLaw.YouthProtection

/-! 게임산업진흥에 관한 법률 -/

namespace KoreanLaw.Games

/-- 제2조제10호. 청소년 보호법 제2조제1호의 연령과 연도 기준을 따른다. -/
abbrev youth (age : Nat) (reachedYearOfNineteenthBirthday : Prop) : Prop :=
  YouthProtection.youth age reachedYearOfNineteenthBirthday

/-- 제21조제2항. 각 등급에서 정한 나이 및 청소년 해당 여부에 따른 이용 범위. -/
inductive Rating where
  | allAges | twelve | fifteen | adultsOnly

/-- 제21조제2항. 제4호의 청소년이용불가는 제2조제10호의 정의를 사용한다. -/
abbrev agePermitted (rating : Rating) (age : Nat) (reachedYearOfNineteenthBirthday : Prop) : Prop :=
  match rating with
  | .allAges => True
  | .twelve => 12 ≤ age
  | .fifteen => 15 ≤ age
  | .adultsOnly => ¬youth age reachedYearOfNineteenthBirthday

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 게임산업진흥종합계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제3항제2호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound5p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제3항. 유통질서의 확립 중 ‘3시간 이내’. -/
abbrev bound9p3 (hours : Nat) : Prop :=
  hours ≤ 3

/-- 제12조의3제4항. 게임과몰입 예방조치 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s3p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조의3제6항. 게임과몰입 예방조치 등 중 ‘10일 이내’. -/
abbrev bound12s3p6 (days : Nat) : Prop :=
  days ≤ 10

/-- 제16조제3항. 게임물관리위원회 중 ‘9명 이내’. -/
abbrev bound16p3 (people : Nat) : Prop :=
  people ≤ 9

/-- 제17조의2제1항. 위원의 제척ㆍ기피 및 회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 위원회규정의 제정과 개정 등 중 ‘20일 이상’. -/
abbrev bound19p1 (days : Nat) : Prop :=
  days ≥ 20

/-- 제21조제2항제2호. 등급분류 중 ‘12세 미만’. -/
abbrev bound21p2i2 (age : Nat) : Prop :=
  age < 12

/-- 제21조제2항제3호. 등급분류 중 ‘15세 미만’. -/
abbrev bound21p2i3 (age : Nat) : Prop :=
  age < 15

/-- 제21조제5항. 등급분류 중 ‘24시간 이내’. -/
abbrev bound21p5 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제21조제6항. 등급분류 중 ‘24시간 이내’. -/
abbrev bound21p6 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제21조제7항. 등급분류 중 ‘7일 이내’. -/
abbrev bound21p7 (days : Nat) : Prop :=
  days ≤ 7

/-- 제21조의2제1항. 자체등급분류사업자의 지정 중 ‘3년 이내’. -/
abbrev bound21s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조의2제2항제3호. 자체등급분류사업자의 지정 중 ‘2인 이상’. -/
abbrev bound21s2p2i3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제21조의3제1항제7호. 자체등급분류사업자 등의 준수사항 중 ‘4회 이상’. -/
abbrev bound21s3p1i7 (times : Nat) : Prop :=
  times ≥ 4

/-- 제21조의3제1항제10호. 자체등급분류사업자 등의 준수사항 중 ‘1회 이상’. -/
abbrev bound21s3p1i10 (times : Nat) : Prop :=
  times ≥ 1

/-- 제21조의5제1항. 해외 게임물의 이용제공 중 각 호의 결합(모두). -/
abbrev allItems21s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제21조의6제2항. 자체등급분류사업자의 재지정 중 ‘5년 이내’. -/
abbrev bound21s6p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조의7제1항. 자체등급분류사업자의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의7제1항. 자체등급분류사업자의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound21s7p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조의7제4항. 자체등급분류사업자의 지정취소 등 중 ‘10일 이내’. -/
abbrev bound21s7p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제23조제1항. 등급의 재분류 등 중 ‘30일 이내’. -/
abbrev bound23p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제2항. 등급의 재분류 등 중 ‘15일 이내’. -/
abbrev bound23p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제24조. 등급분류의 통지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의2제1항. 등급분류 업무의 위탁 등 중 ‘5년 이내’. -/
abbrev bound24s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조의2제3항. 등급분류 업무의 위탁 등 중 ‘5년 이내’. -/
abbrev bound24s2p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조의3제1호. 등급분류기관의 준수사항 중 ‘10일 이내’. -/
abbrev bound24s3i1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제24조의3제1호의2. 등급분류기관의 준수사항 중 ‘10일 이내’. -/
abbrev bound24s3i1s2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제24조의3제2호. 등급분류기관의 준수사항 중 ‘매년’의 주기. -/
abbrev annual24s3i2 (years : Nat) : Prop :=
  years = 1

/-- 제24조의3제3호. 등급분류기관의 준수사항 중 ‘매년’의 주기. -/
abbrev annual24s3i3 (years : Nat) : Prop :=
  years = 1

/-- 제24조의4. 등급분류기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의4. 등급분류기관의 지정취소 중 ‘6개월 이내’. -/
abbrev bound24s4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제3항. 게임제작업 등의 등록 중 ‘15일 이내’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제26조제5항. 게임제공업 등의 허가 등 중 ‘15일 이내’. -/
abbrev bound26p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제27조. 영업의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제2항. 영업의 승계 중 ‘1년 이내’. -/
abbrev bound29p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제5항. 영업의 승계 중 ‘15일 이내’. -/
abbrev bound29p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제30조제1항. 폐업 및 직권말소 중 ‘30일 이내’. -/
abbrev bound30p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제35조제1항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제2항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제3항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제4항. 허가취소 등 중 ‘7일 이내’. -/
abbrev bound35p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제36조제1항. 과징금 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 과징금 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제36조제2항. 과징금 부과 중 ‘매년’의 주기. -/
abbrev annual36p2 (years : Nat) : Prop :=
  years = 1

/-- 제38조제3항. 폐쇄 및 수거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item1s2 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제10항. 폐쇄 및 수거 등 중 ‘7일 이내’. -/
abbrev bound38p10 (days : Nat) : Prop :=
  days ≤ 7

/-- 제39조의2제1항. 포상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제2항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제44조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound44p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제44조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item1s2 item1s3 item2 item3s2 item4 item5 item5s2 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3s2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제45조. 벌칙 중 ‘2년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 2

/-- 제45조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제46조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item3s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item5 ∨ item6

/-- 제46조. 벌칙 중 ‘1년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 1

/-- 제46조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제47조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare47 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제48조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount48p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제48조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p2 (item1 item1s2 item1s3 item2 item2s2 item2s3 item2s4 item2s5 item2s6 item2s7 item2s8 item3 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item2s5 ∨ item2s6 ∨ item2s7 ∨ item2s8 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제48조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Games
