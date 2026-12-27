import KoreanLaw.Core

/-! 장기등 이식에 관한 법률 -/

namespace KoreanLaw.OrganTransplant

/-- 제22조제4항. 제1항부터 제3항까지의 동의자가 수술 개시 전에 철회할 수 있는 요건. -/
abbrev mayWithdraw (consented surgeryStarted : Prop) : Prop :=
  consented ∧ ¬surgeryStarted

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제6호. ‘가족’ 또는 ‘유족’의 정의 중 ‘14세 미만’. -/
abbrev bound4i6 (age : Nat) : Prop :=
  age < 14

/-- 제6조의2제1항. 생명나눔 주간 지정 및 공원 조성 등 중 ‘매년’의 주기. -/
abbrev annual6s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 장기등의 매매행위 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의2제1항. 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조의2제2항. 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조의2제3항. 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual7s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 위원회의 구성과 운영 중 ‘15명 이상 20명 이하’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 20

/-- 제11조제1항. 장기등의 적출ㆍ이식의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항. 장기등의 적출ㆍ이식의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제4항. 장기등의 적출ㆍ이식의 금지 등 중 ‘16세 이상’. -/
abbrev bound11p4 (age : Nat) : Prop :=
  age ≥ 16

/-- 제12조제3항. 장기등의 기증에 관한 동의 중 ‘2명 이상’. -/
abbrev bound12p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제16조제3항. 뇌사판정의료기관 및 뇌사판정위원회 중 ‘2명 이상’. -/
abbrev bound16p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제16조제3항. 뇌사판정의료기관 및 뇌사판정위원회 중 ‘1명 이상’. -/
abbrev bound16p3n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제16조제3항. 뇌사판정의료기관 및 뇌사판정위원회 중 ‘4명 이상 6명 이하’. -/
abbrev bound16p3n3 (people : Nat) : Prop :=
  people ≥ 4 ∧ people ≤ 6

/-- 제17조제3항. 뇌사추정자의 신고 및 뇌사판정의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 뇌사판정 등 중 ‘2명 이상’. -/
abbrev bound18p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제2항. 뇌사판정 등 중 ‘2명 이상’. -/
abbrev bound18p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제2항. 뇌사판정 등 중 ‘1명 이상’. -/
abbrev bound18p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조제2항. 뇌사판정대상자관리전문기관 중 각 호의 결합(모두). -/
abbrev allItems19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제22조제1항. 장기등의 적출 요건 중 ‘16세 이상’. -/
abbrev bound22p1 (age : Nat) : Prop :=
  age ≥ 16

/-- 제22조제1항. 장기등의 적출 요건 중 ‘16세 미만’. -/
abbrev bound22p1n2 (age : Nat) : Prop :=
  age < 16

/-- 제22조제3항. 장기등의 적출 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제3항제2호. 장기등의 적출 요건 중 ‘16세 미만’. -/
abbrev bound22p3i2 (age : Nat) : Prop :=
  age < 16

/-- 제26조제3항. 이식대상자 선정 등 중 ‘16세 이상’. -/
abbrev bound26p3 (age : Nat) : Prop :=
  age ≥ 16

/-- 제26조제3항. 이식대상자 선정 등 중 ‘20세 미만’. -/
abbrev bound26p3n2 (age : Nat) : Prop :=
  age < 20

/-- 제27조. 뇌사판정 의사의 장기등의 적출 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의2. 국외 장기등 이식자에 대한 관리 중 ‘30일 이내’. -/
abbrev bound27s2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조. 기록의 열람 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2제2항. 장기등 기증ㆍ적출ㆍ이식 통계의 작성ㆍ관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation30s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제1항. 비밀의 유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제2항. 비밀의 유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항. 장기등기증자 등에 대한 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제36조제1항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 지정취소 등 중 ‘1년 이내’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제2항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제36조제2항. 지정취소 등 중 ‘3년 이내’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제3항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제3항. 지정취소 등 중 ‘1년 이내’. -/
abbrev bound36p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제5항. 지정취소 등 중 ‘1년 이내’. -/
abbrev bound36p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제44조제1항. 벌칙 중 ‘2년 이상’. -/
abbrev bound44p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제44조제1항제4호. 벌칙 중 ‘16세 이상’. -/
abbrev bound44p1i4 (age : Nat) : Prop :=
  age ≥ 16

/-- 제44조제2항. 벌칙 중 ‘5년 이상’. -/
abbrev bound44p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제45조제1항. 벌칙 중 ‘2년 이상’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제45조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound45p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제45조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제45조제3항. 벌칙 중 ‘7년 이하’. -/
abbrev bound45p3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제45조제3항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount45p3 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제46조제1항. 벌칙 중 ‘1년 이상’. -/
abbrev bound46p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제46조제2항. 벌칙 중 ‘2년 이상’. -/
abbrev bound46p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제46조제3항. 벌칙 중 ‘5년 이상’. -/
abbrev bound46p3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제47조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제47조제2항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제47조제3항. 벌칙 중 ‘10년 이하’. -/
abbrev bound47p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제47조제3항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제48조. 벌칙 중 ‘5년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제49조. 벌칙 중 ‘3년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제50조. 벌칙 중 ‘2년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 2

/-- 제50조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제51조. 자격정지의 병과 중 ‘10년 이하’. -/
abbrev bound51 (years : Nat) : Prop :=
  years ≤ 10

/-- 제52조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare52 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제53조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제53조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제53조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount53p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제53조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount53p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.OrganTransplant
