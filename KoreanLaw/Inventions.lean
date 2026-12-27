import KoreanLaw.Core

/-! 발명진흥법 -/

namespace KoreanLaw.Inventions

/-- 제12조. 직무발명 완성 시 지체 없는 서면 통지와 공동발명자의 공동 통지. -/
abbrev notification (inventors : Nat) (prompt written electronic jointNotice : Prop) : Prop :=
  0 < inventors ∧ prompt ∧ (written ∨ electronic) ∧ (2 ≤ inventors → jointNotice)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 발명진흥종합시책 중 ‘매년’의 주기. -/
abbrev annual3p1 (years : Nat) : Prop :=
  years = 1

/-- 제3조제2항. 발명진흥종합시책 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제4조제1항. 발명진흥보조금의 지급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조. 발명의 날 중 ‘매년’의 주기. -/
abbrev annual5 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 여성 발명 활동의 촉진 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제8조의2제2항. 사회적 약자의 발명 활동 촉진 중 각 호의 결합(모두). -/
abbrev allItems8s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제11조제2항. 직무발명보상제도의 실시와 지원시책 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제11조의2제4항. 직무발명보상 우수기업 인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조. 직무발명 완성사실의 통지 중 ‘2명 이상’. -/
abbrev bound12 (people : Nat) : Prop :=
  people ≥ 2

/-- 제16조의2제6항. 승계한 권리의 포기 및 종업원등의 양수 중 ‘2명 이상’. -/
abbrev bound16s2p6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제1항. 직무발명 관련 분쟁의 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제18조제2항. 직무발명 관련 분쟁의 조정 등 중 ‘30일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제2항. 직무발명 관련 분쟁의 조정 등 중 ‘30일 이내’. -/
abbrev bound18p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제3항. 직무발명 관련 분쟁의 조정 등 중 ‘60일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제18조제3항. 직무발명 관련 분쟁의 조정 등 중 ‘1명 이상’. -/
abbrev bound18p3n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제20조의6제1항. 산업재산권 활동 등에 대한 실태조사 중 ‘매년’의 주기. -/
abbrev annual20s6p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제8항. 지역지식재산센터 중 ‘3개월 이내’. -/
abbrev bound23p8 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조제10항. 지역지식재산센터 중 ‘매년’의 주기. -/
abbrev annual23p10 (years : Nat) : Prop :=
  years = 1

/-- 제24조제1항. 지역지식재산센터의 등록말소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제1항. 지역지식재산센터의 등록말소 등 중 ‘6개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제1항제5호. 지역지식재산센터의 등록말소 등 중 ‘3년이내’. -/
abbrev bound24p1i5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조제2항. 선행기술 조사 중 각 호의 결합(모두). -/
abbrev allItems25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제26조제2항. 특허관리전담부서 설치 중 각 호의 결합(모두). -/
abbrev allItems26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제26조의2제3항. 공익변리사 특허상담센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제1항. 평가기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 평가기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound31p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조의4제1항. 발명 등의 평가에 대한 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조의3제1항. 담보 산업재산권 매입ㆍ활용사업에 필요한 자금의 조성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 특허기술사업화지원센터의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조의2. 우수 발명품의 홍보 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의2제1항. 육성시책의 수립 및 시행 중 ‘매년’의 주기. -/
abbrev annual40s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제40조의2제2항. 육성시책의 수립 및 시행 중 각 호의 결합(모두). -/
abbrev allItems40s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제40조의3제4항. 산업재산권 서비스업의 경쟁력 강화 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의3제4항. 산업재산권 서비스업의 경쟁력 강화 중 ‘6개월 이내’. -/
abbrev bound40s3p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제40조의7제2항. 산업재산권 서비스업 전문회사 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제2항. 산업재산권분쟁조정위원회 중 ‘15명 이상 100명 이하’. -/
abbrev bound41p2 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 100

/-- 제41조제3항. 산업재산권분쟁조정위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조제5항. 산업재산권분쟁조정위원회 중 ‘15명 이상’. -/
abbrev bound41p5 (people : Nat) : Prop :=
  people ≥ 15

/-- 제41조의2제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제41조의3. 위원의 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조. 조정부 중 ‘3명 이내’. -/
abbrev bound42 (people : Nat) : Prop :=
  people ≤ 3

/-- 제43조제3항. 조정의 신청 등 중 ‘3개월 이내’. -/
abbrev bound43p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조의2제1항. 조정신청을 할 수 있는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p1 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제46조의2제1항. 조정의 거부 및 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제2항. 소멸시효의 중단 등 중 ‘1개월 이내’. -/
abbrev bound47p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제50조제2항. 산업재산권의 공유 및 상호사용 촉진 중 각 호의 결합(모두). -/
abbrev allItems50p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제51조제6항. 한국지식재산연구원 중 각 호의 결합(모두). -/
abbrev allItems51p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제57조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle57s2 (years : Nat) : Prop :=
  years = 3

/-- 제58조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제58조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제58조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound58p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount58p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제58조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound58p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount58p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제58조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare58s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제60조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6

/-- 제60조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조제2항. 과태료 중 ‘150만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 1500000

end KoreanLaw.Inventions
