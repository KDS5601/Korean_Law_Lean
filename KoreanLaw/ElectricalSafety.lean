import KoreanLaw.Core

/-! 전기안전관리법 -/

namespace KoreanLaw.ElectricalSafety

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 전기안전관리 기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 전기안전관리 기본계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제4항. 전기안전관리 기본계획 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 전기안전관리 관련 기술의 연구ㆍ개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제12조제9항. 일반용전기설비의 점검 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제10항. 일반용전기설비의 점검 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p10 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 안전등급 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조. 적합명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의2제1항. 전기자동차 충전시설의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제3항. 전기안전관리자의 선임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제3항. 전기안전관리자의 선임 및 해임신고 등 중 ‘30일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제2항. 전기안전관리업무를 전문으로 하는 자 등의 등록 중 ‘30일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제1항. 등록의 결격사유 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제2항. 등록의 결격사유 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제2항. 등록의 결격사유 및 취소 등 중 ‘6개월 이내’. -/
abbrev bound27p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제2항제5호. 등록의 결격사유 및 취소 등 중 ‘6개월 이내’. -/
abbrev bound27p2i5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제1항. 전기안전관리업무에 대한 실태조사 등 중 ‘1회 이상’. -/
abbrev bound29p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제29조제1항. 전기안전관리업무에 대한 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual29p1 (years : Nat) : Prop :=
  years = 1

/-- 제32조제1항. 임원 중 ‘8명 이내’. -/
abbrev bound32p1 (people : Nat) : Prop :=
  people ≤ 8

/-- 제35조. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 전기안전종합정보시스템의 구축ㆍ운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation38p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제2항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제2항. 관리ㆍ감독 중 ‘6개월 이내’. -/
abbrev bound44p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조제3항. 관리ㆍ감독 중 ‘5천만원 이하’(원 단위). -/
abbrev amount44p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제46조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조. 벌칙 중 ‘2년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 2

/-- 제46조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조. 벌칙 중 ‘1년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제50조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item1s2 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제52조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제52조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제52조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ElectricalSafety
