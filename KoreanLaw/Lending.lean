import KoreanLaw.Core

/-! 대부업 등의 등록 및 금융이용자 보호에 관한 법률 -/

namespace KoreanLaw.Lending

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제3조제4항제1호. 등록 등 중 ‘30일 이내’. -/
abbrev bound3p4i1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제4조제1항. 임원 등의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제5조제1항. 변경등록 등 중 ‘15일 이내’. -/
abbrev bound5p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제6조의2제3항. 중요 사항의 자필 기재 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의2제1항. 대부계약의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의2제1항제4호. 대부계약의 효력 중 ‘3배 이상’. -/
abbrev bound8s2p1i4 (multiple : Nat) : Prop :=
  multiple ≥ 3

/-- 제8조의2제2항. 대부계약의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 대부조건의 게시와 광고 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조제3항. 대부조건의 게시와 광고 중 각 호의 결합(모두). -/
abbrev allItems9p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조의5제1항. 고용 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의7제2항. 대부업 이용자 보호기준 중 ‘1명 이상’. -/
abbrev bound9s7p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제10조제6항. 대주주와의 거래제한 등 중 ‘1개월 이내’. -/
abbrev bound10p6 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조제1항. 영업정지 및 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 영업정지 및 등록취소 등 중 ‘1년 이내’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제2항. 영업정지 및 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item2s2 item2s3 item2s4 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제13조제6항. 영업정지 및 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조. 등록취소 등에 따른 거래의 종결 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의4제3항. 과징금의 납부기한 연기 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s4p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제1항. 대부업자의 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조의2제1항. 행정처분 사실 등의 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의2제1항제1호. 행정처분 사실 등의 공개 중 ‘5년 이내’. -/
abbrev bound16s2p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조의2제1항제2호. 행정처분 사실 등의 공개 중 ‘5년 이내’. -/
abbrev bound16s2p1i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조의4제2항. 정관 중 각 호의 결합(모두). -/
abbrev allItems18s4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제18조의10제1항. 협회에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조의10제2항. 협회에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조의10제3항. 협회에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s10p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제18조의10제5항. 협회에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s10p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의12제1항. 처분 또는 조치에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound18s12p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조의12제2항. 처분 또는 조치에 대한 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound18s12p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제18조의12제2항. 처분 또는 조치에 대한 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound18s12p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제19조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제19조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제19조제2항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제19조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound19p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제19조제3항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount19p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제19조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제19조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound19p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare20 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제21조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item10s2 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12

/-- 제21조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제21조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item4 item5 item6 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item8 ∨ item9 ∨ item10

/-- 제21조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Lending
