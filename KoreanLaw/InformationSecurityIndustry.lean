import KoreanLaw.Core

/-! 정보보호산업의 진흥에 관한 법률 -/

namespace KoreanLaw.InformationSecurityIndustry

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 정보보호산업 진흥계획 수립 중 ‘5년마다’. -/
abbrev cycle5p2 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 정보보호산업 진흥계획 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 구매수요정보의 제공 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 정보보호시스템의 하자담보 책임 중 ‘1년 이내’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제2항. 정보보호시스템의 하자담보 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 정보보호제품 및 정보보호서비스의 대가 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 우수 정보보호기술등의 지정 중 ‘매년’의 주기. -/
abbrev annual18p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 자금융자 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제21조제2항. 수출 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제3항. 정보보호 전문서비스 기업의 지정ㆍ관리 중 ‘1년마다’. -/
abbrev cycle23p3 (years : Nat) : Prop :=
  years = 1

/-- 제23조제6항. 정보보호 전문서비스 기업의 지정ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제6항. 정보보호 전문서비스 기업의 지정ㆍ관리 중 ‘3개월 이내’. -/
abbrev bound23p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제2항. 분쟁조정위원회의 설치 중 ‘10명 이상 30명 이하’. -/
abbrev bound25p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 30

/-- 제25조제3항. 분쟁조정위원회의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제6항. 분쟁조정위원회의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제2항. 분쟁의 조정 중 ‘60일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제27조제1항. 위원의 제척ㆍ기피 및 회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제29조제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound29p2n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제40조. 벌칙 중 ‘3년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.InformationSecurityIndustry
