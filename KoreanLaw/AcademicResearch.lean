import KoreanLaw.Core

/-! 학술진흥법 -/

namespace KoreanLaw.AcademicResearch

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조제1항. 학술실태조사 중 ‘5년마다’. -/
abbrev cycle13p1 (years : Nat) : Prop :=
  years = 5

/-- 제13조제2항. 학술실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의2제2항. 연구윤리 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의2제3항. 학술지원사업 성과의 소유ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 사업비의 지급 중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제2항. 사업비의 지급 중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 학술지원 대상자 선정 제외 중 ‘1년 이상 10년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제20조제2항. 학술지원 대상자 선정 제외 중 ‘15일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제20조의2제1항. 제재부가금의 부과ㆍ징수 중 ‘5배 이내’. -/
abbrev bound20s2p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제20조의2제2항. 제재부가금의 부과ㆍ징수 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.AcademicResearch
