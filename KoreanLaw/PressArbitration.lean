import KoreanLaw.Core

/-! 언론중재 및 피해구제 등에 관한 법률 -/

namespace KoreanLaw.PressArbitration

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 언론등에 의한 피해구제의 원칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의2제3항. 사망자의 인격권 보호 중 ‘2명 이상’. -/
abbrev bound5s2p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조제5항. 고충처리인 중 ‘매년’의 주기. -/
abbrev annual6p5 (years : Nat) : Prop :=
  years = 1

/-- 제7조제3항. 언론중재위원회의 설치 중 ‘40명 이상 90명 이내’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≥ 40 ∧ people ≤ 90

/-- 제7조제3항. 언론중재위원회의 설치 중 ‘5분의 1 이상’. -/
abbrev ratio7p3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제7조제3항제3호. 언론중재위원회의 설치 중 ‘10년 이상’. -/
abbrev bound7p3i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제4항. 언론중재위원회의 설치 중 ‘2명 이내’. -/
abbrev bound7p4 (people : Nat) : Prop :=
  people ≤ 2

/-- 제7조제4항. 언론중재위원회의 설치 중 ‘2명 이내’. -/
abbrev bound7p4n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제7조제9항. 언론중재위원회의 설치 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes7p9 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제8조제2항. 중재위원의 직무상 독립과 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제1항. 중재부 중 ‘5명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제10조제1항. 중재위원의 제척 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조의2. 중재위원회의 활동 보고 중 ‘매년’의 주기. -/
abbrev annual11s2 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 정정보도 청구의 요건 중 ‘3개월 이내’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조제2항. 정정보도청구권의 행사 중 ‘3일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제15조제4항. 정정보도청구권의 행사 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제1항. 추후보도청구권 중 ‘3개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제18조제3항. 조정신청 중 ‘14일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제19조제2항. 조정 중 ‘14일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제19조제4항. 조정 중 ‘3일 이내’. -/
abbrev bound19p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제22조제1항. 직권조정결정 중 ‘21일 이내’. -/
abbrev bound22p1 (days : Nat) : Prop :=
  days ≤ 21

/-- 제22조제3항. 직권조정결정 중 ‘7일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제23조. 조정에 의한 합의 등의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 재판 중 ‘3개월 이내’. -/
abbrev bound27p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제32조제5항. 시정권고 중 ‘7일 이내’. -/
abbrev bound32p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제34조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.PressArbitration
