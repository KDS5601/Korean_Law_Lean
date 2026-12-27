import KoreanLaw.Core

/-! 독점규제 및 공정거래에 관한 법률 -/

namespace KoreanLaw.FairTrade

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 시장지배적지위의 남용금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조. 시장지배적사업자의 추정 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조. 시장지배적사업자의 추정 중 ‘80억원 미만’(원 단위). -/
abbrev amount6 (won : Nat) : Prop :=
  won < 8000000000

/-- 제6조제1호. 시장지배적사업자의 추정 중 ‘100분의 50 이상’. -/
abbrev ratio6i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제6조제2호. 시장지배적사업자의 추정 중 ‘100분의 75 이상’. -/
abbrev ratio6i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 75 * base

/-- 제6조제2호. 시장지배적사업자의 추정 중 ‘100분의 10 미만’. -/
abbrev ratio6i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 10 * base

/-- 제7조제3항. 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 기업결합의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제2항. 기업결합의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제3항. 기업결합의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 기업결합의 신고 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제11조제3항. 기업결합의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제6항. 기업결합의 신고 중 ‘30일 이내’. -/
abbrev bound11p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제7항. 기업결합의 신고 중 ‘30일 이내’. -/
abbrev bound11p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제10항. 기업결합의 신고 중 ‘30일 이내’. -/
abbrev bound11p10 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 기업결합 신고절차 등의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항제1호. 지주회사 등의 행위제한 등 중 ‘2인 이상’. -/
abbrev bound18p1i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제2항. 지주회사 등의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제2항제3호. 지주회사 등의 행위제한 등 중 ‘100분의 15 미만’. -/
abbrev ratio18p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 15 * base

/-- 제18조제3항. 지주회사 등의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제4항제1호. 지주회사 등의 행위제한 등 중 ‘2년 이내’. -/
abbrev bound18p4i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조제4항제2호. 지주회사 등의 행위제한 등 중 ‘1년 이내’. -/
abbrev bound18p4i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제4항제3호. 지주회사 등의 행위제한 등 중 ‘1년 이내’. -/
abbrev bound18p4i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제4항제5호. 지주회사 등의 행위제한 등 중 ‘100분의 50 이상’. -/
abbrev ratio18p4i5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제18조제5항제1호. 지주회사 등의 행위제한 등 중 ‘2년 이내’. -/
abbrev bound18p5i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조제5항제2호. 지주회사 등의 행위제한 등 중 ‘1년 이내’. -/
abbrev bound18p5i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제5항제3호. 지주회사 등의 행위제한 등 중 ‘1년 이내’. -/
abbrev bound18p5i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항제1호. 일반지주회사의 금융회사 주식 소유 제한에 관한 특례 중 ‘1년 이내’. -/
abbrev bound20p2i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항제1호. 일반지주회사의 금융회사 주식 소유 제한에 관한 특례 중 ‘1년 이내’. -/
abbrev bound20p2i1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항제2호. 일반지주회사의 금융회사 주식 소유 제한에 관한 특례 중 ‘1년 이내’. -/
abbrev bound20p2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항제2호. 일반지주회사의 금융회사 주식 소유 제한에 관한 특례 중 ‘1년 이내’. -/
abbrev bound20p2i2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제3항. 일반지주회사의 금융회사 주식 소유 제한에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조제4항. 일반지주회사의 금융회사 주식 소유 제한에 관한 특례 중 ‘4개월 이내’. -/
abbrev bound20p4 (months : Nat) : Prop :=
  months ≤ 4

/-- 제21조제2항. 상호출자의 금지 등 중 ‘6개월 이내’. -/
abbrev bound21p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조제1항. 대규모내부거래의 이사회 의결 및 공시 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제5항. 대규모내부거래의 이사회 의결 및 공시 중 ‘3분의 2 이상’. -/
abbrev ratio26p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제27조제1항. 비상장회사 등의 중요사항 공시 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 기업집단현황 등에 관한 공시 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제28조제1항제3호. 기업집단현황 등에 관한 공시 중 ‘100분의 50 이상’. -/
abbrev ratio28p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제28조제2항. 기업집단현황 등에 관한 공시 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항제1호. 기업집단현황 등에 관한 공시 중 ‘100분의 20 이상’. -/
abbrev ratio28p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제29조제1항. 특수관계인인 공익법인의 이사회 의결 및 공시 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제5항. 상호출자제한기업집단 등의 지정 등 중 ‘1년 이상’. -/
abbrev bound31p5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제32조제4항. 계열회사 등의 편입 및 제외 등 중 ‘30일 이내’. -/
abbrev bound32p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제34조. 관계 기관에 대한 자료의 확인요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제3항제5호. 과징금 중 ‘100분의 50 미만’. -/
abbrev ratio38p3i5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제40조제1항. 부당한 공동행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제40조제2항. 부당한 공동행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제5항. 부당한 공동행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 자진신고자 등에 대한 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제2항. 자진신고자 등에 대한 감면 등 중 ‘5년 이내’. -/
abbrev bound44p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제45조제1항. 불공정거래행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제47조제1항. 특수관계인에 대한 부당한 이익제공 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제1항. 특수관계인에 대한 부당한 이익제공 등 금지 중 ‘100분의 20 이상’. -/
abbrev ratio47p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제48조. 보복조치의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제1항. 사업자단체의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제2항. 공정거래위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제2항제2호. 공정거래위원회의 구성 등 중 ‘15년 이상’. -/
abbrev bound57p2i2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제57조제2항제3호. 공정거래위원회의 구성 등 중 ‘15년 이상’. -/
abbrev bound57p2i3 (years : Nat) : Prop :=
  years ≥ 15

/-- 제57조제2항제4호. 공정거래위원회의 구성 등 중 ‘15년 이상’. -/
abbrev bound57p2i4 (years : Nat) : Prop :=
  years ≥ 15

/-- 제62조. 위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제73조제2항. 공정거래분쟁조정협의회의 설치 및 구성 중 ‘9명 이내’. -/
abbrev bound73p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제73조제4항. 공정거래분쟁조정협의회의 설치 및 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제73조제4항. 공정거래분쟁조정협의회의 설치 및 구성 중 ‘1명 이상’. -/
abbrev bound73p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제74조제2항. 협의회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes74p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제75조제1항. 협의회 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제76조제6항. 조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조제3항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제77조제4항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조제8항. 위반행위의 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제88조제2항. 위반행위의 시정권고 중 ‘10일 이내’. -/
abbrev bound88p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제89조제3항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems89p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제90조제2항. 동의의결의 절차 중 ‘30일 이상’. -/
abbrev bound90p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제91조제1항. 동의의결의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제92조제1항. 이행강제금 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount92p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제95조. 자료열람요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem95 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제96조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound96p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제96조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound96p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제96조의2제2항. 신고인에 대한 통지 및 재조사 중 ‘30일 이내’. -/
abbrev bound96s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제98조의2제5항. 전자정보처리조직을 통한 문서의 제출 및 송달 중 ‘2주 이내’. -/
abbrev bound98s2p5 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제98조의2제5항. 전자정보처리조직을 통한 문서의 제출 및 송달 중 ‘7일 이내’. -/
abbrev bound98s2p5n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제99조제1항. 소의 제기 중 ‘30일 이내’. -/
abbrev bound99p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제102조제3항. 과징금 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제103조제1항. 과징금 납부기한의 연기 및 분할납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem103p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제103조제2항. 과징금 납부기한의 연기 및 분할납부 중 ‘30일 이내’. -/
abbrev bound103p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제103조제3항. 과징금 납부기한의 연기 및 분할납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem103p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제107조제1항. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제119조. 비밀엄수의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem119 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제120조의3제2항. 자율준수평가기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem120s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제120조의3제2항. 자율준수평가기관의 지정 등 중 ‘1년 이내’. -/
abbrev bound120s3p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제123조제2항. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem123p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제124조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem124p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제124조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound124p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제124조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount124p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제125조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem125 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제125조. 벌칙 중 ‘2년 이하’. -/
abbrev bound125 (years : Nat) : Prop :=
  years ≤ 2

/-- 제126조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem126 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제126조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount126 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제127조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound127p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제127조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount127p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제127조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound127p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제127조제3항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount127p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제128조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare128 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제130조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem130p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제130조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount130p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제130조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount130p1n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제130조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount130p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FairTrade
