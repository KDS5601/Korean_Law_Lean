import KoreanLaw.Core

/-! 공인중개사법 -/

namespace KoreanLaw.Realtors

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제1항. 등록의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제10조제1항제11호. 등록의 결격사유 등 중 ‘300만원 이상’(원 단위). -/
abbrev amount10p1i11 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제18조의2제4항. 중개대상물의 표시ㆍ광고 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의3제2항. 인터넷 표시ㆍ광고 모니터링 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의3제3항. 인터넷 표시ㆍ광고 모니터링 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제1항. 중개사무소의 이전신고 중 ‘10일 이내’. -/
abbrev bound20p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제21조의2제1항. 간판의 철거 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제3항. 부동산거래정보망의 지정 및 이용 중 ‘3개월 이내’. -/
abbrev bound24p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조제5항. 부동산거래정보망의 지정 및 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제5항제4호. 부동산거래정보망의 지정 및 이용 중 ‘1년 이내’. -/
abbrev bound24p5i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조제4항. 손해배상책임의 보장 중 ‘3년 이내’. -/
abbrev bound30p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조제2항. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제1항. 개업공인중개사등의 교육 중 ‘1년 이내’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제1항제1호. 개업공인중개사등의 교육 중 ‘1년 이내’. -/
abbrev bound34p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제1항제2호. 개업공인중개사등의 교육 중 ‘1년 이내’. -/
abbrev bound34p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제2항. 개업공인중개사등의 교육 중 ‘1년 이내’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제2항제1호. 개업공인중개사등의 교육 중 ‘1년 이내’. -/
abbrev bound34p2i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제2항제2호. 개업공인중개사등의 교육 중 ‘1년 이내’. -/
abbrev bound34p2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제3항. 개업공인중개사등의 교육 중 ‘1년 이내’. -/
abbrev bound34p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제3항. 개업공인중개사등의 교육 중 ‘1년 이내’. -/
abbrev bound34p3n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제4항. 개업공인중개사등의 교육 중 ‘2년마다’. -/
abbrev cycle34p4 (years : Nat) : Prop :=
  years = 2

/-- 제35조제1항. 자격의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제1항. 자격의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제37조제1항. 감독상의 명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item3 item4 : Prop) : Prop :=
  item3 ∨ item4

/-- 제38조제1항. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8

/-- 제38조제1항제3호. 등록의 취소 중 ‘2개월 이내’. -/
abbrev bound38p1i3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제38조제1항제8호. 등록의 취소 중 ‘1년 이내’. -/
abbrev bound38p1i8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조제1항제8호. 등록의 취소 중 ‘2회 이상’. -/
abbrev bound38p1i8n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제38조제2항. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제38조제2항제10호. 등록의 취소 중 ‘1년 이내’. -/
abbrev bound38p2i10 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조제2항제10호. 등록의 취소 중 ‘3회 이상’. -/
abbrev bound38p2i10n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제38조제2항제11호. 등록의 취소 중 ‘2년 이내’. -/
abbrev bound38p2i11 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조제2항제11호. 등록의 취소 중 ‘2회 이상’. -/
abbrev bound38p2i11n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제39조제1항. 업무의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제39조제1항제1호. 업무의 정지 중 ‘2개월 이내’. -/
abbrev bound39p1i1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제39조제1항제12호. 업무의 정지 중 ‘1년 이내’. -/
abbrev bound39p1i12 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제1항제12호. 업무의 정지 중 ‘2회 이상’. -/
abbrev bound39p1i12n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제42조제5항. 공제사업 중 ‘매년’의 주기. -/
abbrev annual42p5 (years : Nat) : Prop :=
  years = 1

/-- 제42조의2제2항. 운영위원회 중 ‘19명 이내’. -/
abbrev bound42s2p2 (people : Nat) : Prop :=
  people ≤ 19

/-- 제42조의5. 임원에 대한 제재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제1항. 포상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제47조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제47조의2제2항. 부동산거래질서교란행위 신고센터의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조. 벌칙 중 ‘3년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item1s2 item2 item3 item4 item5 item5s2 item6 item6s2 item7 item7s2 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10

/-- 제49조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제51조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item1s2 item1s3 item1s4 item1s5 item1s6 item5s2 item6 item7 item8 item8s2 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9

/-- 제51조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제51조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p3 (item1 item2 item2s2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제51조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount51p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Realtors
