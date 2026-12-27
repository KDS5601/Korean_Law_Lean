import KoreanLaw.Core

/-! 외국환거래법 -/

namespace KoreanLaw.ForeignExchange

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 적용 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제1항. 외국환거래의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제2항. 외국환거래의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제5항. 외국환거래의 정지 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 외국환업무의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제3항. 외국환중개업무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 업무상의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의2제3항. 외환건전성부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의2제3항. 외환건전성부담금 중 ‘6개월 이내’. -/
abbrev bound11s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조의3제2항. 부담금의 징수 및 이의신청 중 ‘10일 이내’. -/
abbrev bound11s3p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제11조의3제2항. 부담금의 징수 및 이의신청 중 ‘10일 이상’. -/
abbrev bound11s3p2n2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제11조의3제3항. 부담금의 징수 및 이의신청 중 ‘100분의 10 이내’. -/
abbrev ratio11s3p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제11조의3제6항. 부담금의 징수 및 이의신청 중 ‘30일 이내’. -/
abbrev bound11s3p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조의3제7항. 부담금의 징수 및 이의신청 중 ‘14일 이내’. -/
abbrev bound11s3p7 (days : Nat) : Prop :=
  days ≤ 14

/-- 제12조제1항. 인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item5s2 item5s3 item5s4 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item5s4 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제12조제1항. 인가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound12p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제2항. 지급절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조. 지급 또는 수령의 방법의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제4항. 자본거래의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 경고 및 거래정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2항. 경고 및 거래정지 등 중 ‘5년 이내’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제19조제2항. 경고 및 거래정지 등 중 ‘2회 이상’. -/
abbrev bound19p2n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제19조제2항. 경고 및 거래정지 등 중 ‘1년 이내’. -/
abbrev bound19p2n3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조제1항. 벌칙 중 ‘3배 이하’. -/
abbrev bound27p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제27조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제27조의2제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제27조의2제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound27s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조의2제1항. 벌칙 중 ‘3배 이하’. -/
abbrev bound27s2p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제27조의2제1항. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount27s2p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제28조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제29조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제1항. 벌칙 중 ‘3배 이하’. -/
abbrev bound29p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제29조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제29조제1항제3호. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount29p1i3 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제29조제1항제6호. 벌칙 중 ‘2년 이내’. -/
abbrev bound29p1i6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제32조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제2항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제32조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제3항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount32p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제32조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조제4항제3호. 과태료 중 ‘2년 이내’. -/
abbrev bound32p4i3 (years : Nat) : Prop :=
  years ≤ 2

end KoreanLaw.ForeignExchange
