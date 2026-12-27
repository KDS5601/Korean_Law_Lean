import KoreanLaw.Core

/-! 가맹사업거래의 공정화에 관한 법률 -/

namespace KoreanLaw.FranchiseTransactions

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 소규모가맹본부에 대한 적용배제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제1항제1호. 소규모가맹본부에 대한 적용배제 등 중 ‘100만원 이내’(원 단위). -/
abbrev amount3p1i1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제3조제1항제2호. 소규모가맹본부에 대한 적용배제 등 중 ‘2억원 이내’(원 단위). -/
abbrev amount3p1i2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제6조의3제1항. 정보공개서 등록의 거부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의3제1항제3호. 정보공개서 등록의 거부 등 중 ‘1년 미만’. -/
abbrev bound6s3p1i3 (years : Nat) : Prop :=
  years < 1

/-- 제6조의4제1항. 정보공개서 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조의5제2항. 가맹금 예치 등 중 ‘7일 이내’. -/
abbrev bound6s5p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제6조의5제3항. 가맹금 예치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s5p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조의5제3항. 가맹금 예치 등 중 ‘10일 이내’. -/
abbrev bound6s5p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제6조의5제6항. 가맹금 예치 등 중 ‘30일 이내’. -/
abbrev bound6s5p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조의5제7항. 가맹금 예치 등 중 ‘10일 이내’. -/
abbrev bound6s5p7 (days : Nat) : Prop :=
  days ≤ 10

/-- 제7조제3항. 정보공개서의 제공의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제3항. 허위ㆍ과장된 정보제공 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제5항. 허위ㆍ과장된 정보제공 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 가맹금의 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 가맹금의 반환 중 ‘1개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제10조제1항제1호. 가맹금의 반환 중 ‘4개월 이내’. -/
abbrev bound10p1i1 (months : Nat) : Prop :=
  months ≤ 4

/-- 제10조제1항제3호. 가맹금의 반환 중 ‘4개월 이내’. -/
abbrev bound10p1i3 (months : Nat) : Prop :=
  months ≤ 4

/-- 제10조제1항제4호. 가맹금의 반환 중 ‘4개월 이내’. -/
abbrev bound10p1i4 (months : Nat) : Prop :=
  months ≤ 4

/-- 제11조제1항. 가맹계약서의 기재사항 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 불공정거래행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6

/-- 제12조의2제2항. 부당한 점포환경개선 강요 금지 등 중 ‘100분의 40 이내’. -/
abbrev ratio12s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제12조의3제2항. 부당한 영업시간 구속 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의5. 보복조치의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제3항. 가맹계약의 갱신 등 중 ‘15일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제14조제1항. 가맹계약해지의 제한 중 ‘2개월 이상’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≥ 2

/-- 제14조제1항. 가맹계약해지의 제한 중 ‘2회 이상’. -/
abbrev bound14p1n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제14조의3제1항. 가맹점사업자단체의 등록 등 중 각 호의 결합(모두). -/
abbrev allItems14s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제14조의3제4항. 가맹점사업자단체의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s3p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제3항. 자율규약 중 ‘60일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제15조의2제1항. 가맹점사업자피해보상보험계약 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제3항. 협의회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제4항. 협의회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes19p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제20조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제7항. 조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제3항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제4항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 가맹거래사 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제2항. 가맹거래사의 등록 중 ‘5년마다’. -/
abbrev cycle29p2 (years : Nat) : Prop :=
  years = 5

/-- 제31조제1항. 가맹거래사의 등록취소와 자격정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조의2제4항. 가맹사업거래에 대한 교육 등 중 ‘3개월 이내’. -/
abbrev bound31s2p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제1항. 조사개시대상의 제한 등 중 ‘3년 이내’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제2항. 시정권고 중 ‘10일 이내’. -/
abbrev bound34p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제34조의2제3항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems34s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제34조의4제1항. 이행강제금 중 ‘200만원 이하’(원 단위). -/
abbrev amount34s4p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제35조제4항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제2항. 권한의 위임과 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제1항. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제41조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제41조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound41p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조제3항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound41p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 ‘1억원이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제43조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제1항제2호. 과태료 중 ‘2회이상’. -/
abbrev bound43p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제43조제3항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p3n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제4항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43p4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제43조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p4n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p4n3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제43조제5항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount43p5 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제43조제6항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제43조제6항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p6 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제7항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제7항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount43p7 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FranchiseTransactions
