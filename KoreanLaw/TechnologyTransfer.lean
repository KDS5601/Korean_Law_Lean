import KoreanLaw.Core

/-! 기술의 이전 및 사업화 촉진에 관한 법률 -/

namespace KoreanLaw.TechnologyTransfer

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 기술이전ㆍ사업화 정보의 등록 및 제공 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항. 기술이전ㆍ사업화 정보의 등록 및 제공 촉진 중 ‘6개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제3항. 기술거래기관의 지정ㆍ취소 및 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제3항제3호. 기술거래기관의 지정ㆍ취소 및 지원 중 ‘3회 이상’. -/
abbrev bound10p3i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제11조제4항. 공공연구기관의 기술이전ㆍ사업화 전담조직 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조의2제2항. 사업화 전문회사의 지정 및 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조의2제2항제3호. 사업화 전문회사의 지정 및 지정취소 중 ‘3회 이상’. -/
abbrev bound12s2p2i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제14조제4항. 기술거래사의 등록ㆍ육성 및 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조의2제2항. 기술이전ㆍ사업화 촉진사업의 수행기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제3항. 공공기술의 이전ㆍ사업화 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조의4제2항. 출자회사의 설립 등 중 ‘100분의 10 이상’. -/
abbrev ratio21s4p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제21조의6. 기술지주회사의 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의4제1항. 공공연구기관 소속 연구자등의 휴직ㆍ겸임ㆍ겸직 허용 등 중 ‘7년 이내’. -/
abbrev bound25s4p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제25조의4제3항. 공공연구기관 소속 연구자등의 휴직ㆍ겸임ㆍ겸직 허용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s4p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 기술이전ㆍ사업화 추진비용의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제3항. 기술평가기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조제3항제3호. 기술평가기관의 지정 등 중 ‘3회 이상’. -/
abbrev bound35p3i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제35조의2제2항. 기술신탁관리업의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p2 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조의2제3항. 기술신탁관리업의 허가 등 중 ‘5일 이내’. -/
abbrev bound35s2p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제35조의2제4항. 기술신탁관리업의 허가 등 중 ‘20일 이내’. -/
abbrev bound35s2p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제35조의2제5항. 기술신탁관리업의 허가 등 중 ‘10일 이내’. -/
abbrev bound35s2p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제35조의7제1항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제35조의7제1항. 허가취소 등 중 ‘6개월 이내’. -/
abbrev bound35s7p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제35조의7제1항제2호. 허가취소 등 중 ‘3개월 이내’. -/
abbrev bound35s7p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제35조의8제1항. 과징금처분 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35s8p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제37조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제41조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound41p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제3항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount41p3 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제41조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound41p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제4항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount41p4 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.TechnologyTransfer
