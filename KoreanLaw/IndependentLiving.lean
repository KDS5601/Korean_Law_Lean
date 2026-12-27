import KoreanLaw.Core

/-! 장애인활동 지원에 관한 법률 -/

namespace KoreanLaw.IndependentLiving

/-- 제8조제3항. 수급자격심의위원회 인원 상한과 위원 중 위원장 한 명 호선. -/
abbrev committee (members chairs : Nat) (electedFromMembers : Prop) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 9 ∧ electedFromMembers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 국가와 지방자치단체의 책무 중 ‘매년’의 주기. -/
abbrev annual3p2 (years : Nat) : Prop :=
  years = 1

/-- 제3조의2제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제8조제3항. 장애인활동지원 수급자격심의위원회 중 ‘9명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 9

/-- 제10조제1항. 수급자격 심의 기간 중 ‘30일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 수급자격의 유효기간 중 ‘1년 이상’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조의2. 수급자격의 상실 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제2항. 활동지원급여의 종류 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 활동지원급여의 중단 또는 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 활동지원급여의 중단 또는 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의2제1항. 활동지원 응급안전서비스 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의2제1항제2호. 활동지원 응급안전서비스 제공 중 ‘18세 이하’. -/
abbrev bound19s2p1i2 (age : Nat) : Prop :=
  age ≤ 18

/-- 제19조의2제1항제2호. 활동지원 응급안전서비스 제공 중 ‘65세 이상’. -/
abbrev bound19s2p1i2n2 (age : Nat) : Prop :=
  age ≥ 65

/-- 제22조의2제2항. 활동지원기관 운영위원회의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제24조제1항. 활동지원기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조제2항. 활동지원기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항제3호. 활동지원기관 지정의 취소 등 중 ‘3회 이상’. -/
abbrev bound24p2i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제24조의2제1항. 과징금의 부과 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount24s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제24조의2제2항. 과징금의 부과 등 중 ‘5배 이하’. -/
abbrev bound24s2p2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제25조제2항. 활동지원급여의 관리ㆍ평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항제1호. 활동지원급여의 관리ㆍ평가 중 ‘1년 미만’. -/
abbrev bound25p2i1 (years : Nat) : Prop :=
  years < 1

/-- 제28조제2항. 활동지원사교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제2항제3호. 활동지원사교육기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound28p2i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조. 활동지원인력의 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제29조의2제2항. 결격사유 확인을 위한 범죄경력조회 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조제1항. 활동지원인력의 자격 취소 및 자격 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조제1항제4호. 활동지원인력의 자격 취소 및 자격 정지 등 중 ‘3회 이상’. -/
abbrev bound30p1i4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제30조제2항. 활동지원인력의 자격 취소 및 자격 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제3항. 본인부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제1항. 부당지급급여의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제4항. 부당지급급여의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 이의신청 중 ‘90일 이내’. -/
abbrev bound36p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제36조제4항. 이의신청 중 ‘90일 이내’. -/
abbrev bound36p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제42조제2항. 자료의 제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제1항. 질문 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제47조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound47p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare48 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제49조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.IndependentLiving
