import KoreanLaw.Core

/-! 양육비 이행확보 및 지원에 관한 법률 -/

namespace KoreanLaw.ChildSupport

/-- 제3조제2항. 비양육부ㆍ모가 부양능력 없는 미성년자일 때 그 부모에게 지급 의무가 생기는 단서. -/
abbrev grandparentDuty (noncustodialParentMinor ableToSupport : Prop) : Prop :=
  noncustodialParentMinor ∧ ¬ableToSupport

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 양육비이행심의위원회 중 ‘14명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 14

/-- 제7조제3항. 양육비이행관리원 중 각 호의 결합(모두). -/
abbrev allItems7p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제15조제2항. 양육비 이행 청구 및 조사 중 ‘1개월 이내’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제16조제2항. 양육비 채무자의 재산 등에 관한 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제2항. 양육비 채무자의 재산에 대한 추심 중 ‘7일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제21조의3제2항. 운전면허 정지처분 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의5제2항. 명단 공개 중 ‘10일 이상’. -/
abbrev bound21s5p2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제21조의6제1항. 양육비 선지급 신청 중 각 호의 결합(모두). -/
abbrev allItems21s6p1 (item1 item3 : Prop) : Prop :=
  item1 ∧ item3

/-- 제21조의7제1항. 양육비 선지급의 결정 중 ‘30일 이내’. -/
abbrev bound21s7p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조의8제2항. 양육비 선지급 결정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의11제5항. 양육비 선지급을 위한 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s11p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의11제6항. 양육비 선지급을 위한 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s11p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의13제1항. 양육비 선지급 결정 등에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound21s13p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조의13제1항. 양육비 선지급 결정 등에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound21s13p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조의15제2항. 전산관리시스템의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조. 양육비 이행확보 지원의 우선 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제27조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조제2항제2호. 벌칙 중 ‘1년 이내’. -/
abbrev bound27p2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound27p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ChildSupport
