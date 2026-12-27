import KoreanLaw.Core

/-! 민간임대주택에 관한 특별법 -/

namespace KoreanLaw.PrivateRental

/-- 제5조제3항. 등록사항 변경 신고 의무와 국토교통부령으로 정한 경미한 사항의 예외. -/
abbrev changeReport (registered intendsChange minorChange reported : Prop) : Prop :=
  registered ∧ intendsChange ∧ ¬minorChange → reported

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제4호. ‘공공지원민간임대주택’의 정의 중 ‘10년 이상’. -/
abbrev bound2i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제2조제5호. ‘장기일반민간임대주택’의 정의 중 ‘10년 이상’. -/
abbrev bound2i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제2조제6호의2. ‘단기민간임대주택’의 정의 중 ‘6년 이상’. -/
abbrev bound2i6s2 (years : Nat) : Prop :=
  years ≥ 6

/-- 제4조제2항. 국가 등의 지원 중 ‘2명 이상’. -/
abbrev bound4p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제5조제4항. 임대사업자의 등록 중 ‘7일 이내’. -/
abbrev bound5p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제5조제7항. 임대사업자의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의3제4항. 조합원 모집신고 및 공개모집 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s3p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조의5제2항. 청약 철회 및 가입비등의 반환 등 중 ‘30일 이내’. -/
abbrev bound5s5p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조의5제4항. 청약 철회 및 가입비등의 반환 등 중 ‘7일 이내’. -/
abbrev bound5s5p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제5조의5제5항. 청약 철회 및 가입비등의 반환 등 중 ‘10일 이내’. -/
abbrev bound5s5p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제5조의6. 임대사업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 임대사업자 등록의 말소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item12s2 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제6조제1항제12호의2. 임대사업자 등록의 말소 중 ‘2회 이상’. -/
abbrev bound6p1i12s2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제6조제1항제13호. 임대사업자 등록의 말소 중 ‘3회 이상’. -/
abbrev bound6p1i13 (times : Nat) : Prop :=
  times ≥ 3

/-- 제6조제4항. 임대사업자 등록의 말소 중 ‘7일 이내’. -/
abbrev bound6p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제7조제4항. 주택임대관리업의 등록 중 ‘5일 이내’. -/
abbrev bound7p4 (days : Nat) : Prop :=
  days ≤ 5

/-- 제8조제1호. 주택임대관리업의 등록기준 중 ‘1억원 이상’(원 단위). -/
abbrev amount8i1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제9조. 주택임대관리업의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제1항. 주택임대관리업의 등록말소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조제1항. 주택임대관리업의 등록말소 등 중 ‘1년 이내’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제1항제2호. 주택임대관리업의 등록말소 등 중 ‘2회 이상’. -/
abbrev bound10p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제10조제1항제4호. 주택임대관리업의 등록말소 등 중 ‘1년 이상’. -/
abbrev bound10p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제2항. 주택임대관리업의 등록말소 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount10p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제4항. 토지 등의 우선 공급 중 ‘4년 이하’. -/
abbrev bound18p4 (years : Nat) : Prop :=
  years ≤ 4

/-- 제21조의2제1항. 용적률의 완화로 건설되는 주택의 공급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조의2제1항제4호. 용적률의 완화로 건설되는 주택의 공급 등 중 ‘20년 이상’. -/
abbrev bound21s2p1i4 (years : Nat) : Prop :=
  years ≥ 20

/-- 제22조제1항. 촉진지구의 지정 중 각 호의 결합(모두). -/
abbrev allItems22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제23조제5항. 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항. 촉진지구의 지정 절차 중 ‘30일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제4항. 촉진지구 지정 등의 고시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 촉진지구 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항제1호. 촉진지구 지정의 해제 중 ‘2년 이내’. -/
abbrev bound27p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조제3항. 다른 법률에 따른 인가ㆍ허가 등의 의제 중 ‘30일 이내’. -/
abbrev bound29p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제1항. 관계 법률에 관한 특례 중 ‘90일 이내’. -/
abbrev bound30p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제30조제3항. 관계 법률에 관한 특례 중 ‘30일 이내’. -/
abbrev bound30p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제4항. 관계 법률에 관한 특례 중 ‘40일 이내’. -/
abbrev bound30p4 (days : Nat) : Prop :=
  days ≤ 40

/-- 제31조제2항. 개발제한구역에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제2항제1호. 개발제한구역에 관한 특례 중 ‘2년 이내’. -/
abbrev bound31p2i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제2항. 공공지원민간임대주택 통합심의위원회 중 ‘24명 이내’. -/
abbrev bound32p2 (people : Nat) : Prop :=
  people ≤ 24

/-- 제32조제3항제3호. 공공지원민간임대주택 통합심의위원회 중 ‘1명 이상’. -/
abbrev bound32p3i3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제32조제4항. 공공지원민간임대주택 통합심의위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes32p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제34조제1항. 토지등의 수용 등 중 ‘3분의 2 이상’. -/
abbrev ratio34p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제34조제1항. 토지등의 수용 등 중 ‘2분의 1 이상’. -/
abbrev ratio34p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제36조제1항. 「국유재산법」 등에 관한 특례 중 ‘50년 이내’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 50

/-- 제40조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제6항. 민간임대주택의 공급 중 ‘7일 이내’. -/
abbrev bound42p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제42조의6제1항. 자료요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation42s6p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제43조제4항. 임대의무기간 및 양도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제4항제2호. 임대의무기간 및 양도 등 중 ‘20년 이상’. -/
abbrev bound43p4i2 (years : Nat) : Prop :=
  years ≥ 20

/-- 제43조제4항제2호. 임대의무기간 및 양도 등 중 ‘20년 이상’. -/
abbrev bound43p4i2n2 (years : Nat) : Prop :=
  years ≥ 20

/-- 제44조제3항. 임대료 중 ‘1년 이내’. -/
abbrev bound44p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제46조제1항. 임대차계약 신고 중 ‘3개월 이내’. -/
abbrev bound46p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제46조제4항. 임대차계약 신고 중 ‘10일 이내’. -/
abbrev bound46p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제47조제2항. 표준임대차계약서 중 각 호의 결합(모두). -/
abbrev allItems47p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제49조제1항. 임대보증금에 대한 보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조제7항. 임대보증금에 대한 보증 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제2항. 임차인대표회의 중 ‘30일 이내’. -/
abbrev bound52p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제55조제2항. 임대주택분쟁조정위원회 중 ‘10명 이내’. -/
abbrev bound55p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제55조제4항. 임대주택분쟁조정위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제55조제4항. 임대주택분쟁조정위원회 중 ‘1명 이상’. -/
abbrev bound55p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제55조제4항. 임대주택분쟁조정위원회 중 ‘6명 이상’. -/
abbrev bound55p4n2 (people : Nat) : Prop :=
  people ≥ 6

/-- 제55조제4항제1호. 임대주택분쟁조정위원회 중 ‘1년 이상’. -/
abbrev bound55p4i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제55조제4항제2호. 임대주택분쟁조정위원회 중 ‘1년 이상’. -/
abbrev bound55p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제55조제4항제3호. 임대주택분쟁조정위원회 중 ‘3년 이상’. -/
abbrev bound55p4i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제56조제1항. 분쟁의 조정신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제2항. 분쟁의 조정신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조제1항. 협회의 설립인가 등 중 ‘5인 이상’. -/
abbrev bound59p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제59조의2제1항. 임대사업 등의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem59s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제60조의2제1항. 보증금반환채무를 이행하지 아니한 임대사업자의 공개 중 ‘1억원 이상’(원 단위). -/
abbrev amount60s2p1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제60조의2제4항. 보증금반환채무를 이행하지 아니한 임대사업자의 공개 중 ‘1개월 이내’. -/
abbrev bound60s2p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제63조제1항. 가산금리 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제1항제2호. 가산금리 중 ‘6개월 이상’. -/
abbrev bound63p1i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제65조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound65p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제65조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제65조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제65조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound65p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제65조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제65조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제65조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound65p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제67조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p2 (item1 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제67조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제67조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제67조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount67p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제67조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p4 (item2 item2s2 item3 : Prop) : Prop :=
  item2 ∨ item2s2 ∨ item3

/-- 제67조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount67p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제67조제5항. 과태료 중 ‘100분의 10 이하’. -/
abbrev ratio67p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

end KoreanLaw.PrivateRental
