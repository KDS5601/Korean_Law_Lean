import KoreanLaw.Core

/-! 소방시설 설치 및 관리에 관한 법률 -/

namespace KoreanLaw.FireFacilities

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 관계인의 의무 중 ‘매년’의 주기. -/
abbrev annual4p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제6항. 성능위주설계 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제1항. 자동차에 설치 또는 비치하는 소화기 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제3항. 자동차에 설치 또는 비치하는 소화기 중 ‘매년’의 주기. -/
abbrev annual11p3 (years : Nat) : Prop :=
  years = 1

/-- 제13조제4항. 소방시설기준 적용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제2항. 특정소방대상물별로 설치하여야 하는 소방시설의 정비 등 중 ‘1회 이상’. -/
abbrev bound14p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제27조. 관리사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조. 자격의 취소ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제28조. 자격의 취소ㆍ정지 중 ‘1년 이내’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제1항. 관리업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제3항. 관리업의 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 등록의 취소와 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조제1항. 등록의 취소와 영업정지 등 중 ‘6개월 이내’. -/
abbrev bound35p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조제1항제4호. 등록의 취소와 영업정지 등 중 ‘2개월 이내’. -/
abbrev bound35p1i4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제36조제1항. 과징금처분 중 ‘3천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제6항. 소방용품의 형식승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제9항. 소방용품의 형식승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제1항. 형식승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제1항. 형식승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound39p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제39조제2항. 형식승인의 취소 등 중 ‘2년 이내’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조제1항. 성능인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조제1항. 성능인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound42p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제2항. 성능인증의 취소 등 중 ‘2년 이내’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조제5항. 우수품질 제품에 대한 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조. 우수품질인증 소방용품에 대한 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제1항. 제품검사 전문기관의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems46p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제47조. 전문기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조. 전문기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound47 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조제2호. 전문기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound47i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제48조제2항. 전산시스템 구축 및 운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제49조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제51조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제53조. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제55조제1항. 위반행위의 신고 및 신고포상금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound56p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제56조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제56조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound56p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제56조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound56p2n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제56조제2항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount56p2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제56조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount56p2n2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제57조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제57조. 벌칙 중 ‘3년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제58조. 벌칙 중 ‘1년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제59조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제59조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제60조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare60 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제61조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제61조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FireFacilities
