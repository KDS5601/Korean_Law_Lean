import KoreanLaw.Core

/-! 장애인 등에 대한 특수교육법 -/

namespace KoreanLaw.SpecialEducation

/-- 제3조제2항. 의무교육 연령. 단서에 해당하지 않으면 연장 연수는 0으로 입력. -/
abbrev compulsoryAge (age extensionYears : Nat) : Prop :=
  3 ≤ age ∧ age ≤ 17 + extensionYears

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 의무교육 등 중 ‘3세미만’. -/
abbrev bound3p1 (age : Nat) : Prop :=
  age < 3

/-- 제7조제2항. 위탁교육기관의 변경신청 중 ‘30일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 특수교육에 관한 연차보고서 중 ‘매년’의 주기. -/
abbrev annual12p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제1항. 특수교육 실태조사 중 ‘3년마다’. -/
abbrev cycle13p1 (years : Nat) : Prop :=
  years = 3

/-- 제13조제2항. 특수교육 실태조사 중 ‘3년마다’. -/
abbrev cycle13p2 (years : Nat) : Prop :=
  years = 3

/-- 제13조제3항. 특수교육 실태조사 중 ‘매년’의 주기. -/
abbrev annual13p3 (years : Nat) : Prop :=
  years = 1

/-- 제13조제4항. 특수교육 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 특수교육대상자의 선정 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제16조제1항. 특수교육대상자의 선정절차 및 교육지원 내용의 결정 중 ‘30일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제1항. 특수교육대상자의 배치 및 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 장애영아의 교육지원 중 ‘3세 미만’. -/
abbrev bound18p1 (age : Nat) : Prop :=
  age < 3

/-- 제18조제2항. 장애영아의 교육지원 중 ‘3세 미만’. -/
abbrev bound18p2 (age : Nat) : Prop :=
  age < 3

/-- 제22조제3항. 개별화교육 중 ‘14일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제24조제1항. 전공과의 설치ㆍ운영 중 ‘1년 이상’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제26조제1항. 방과후 과정을 운영하는 유치원 과정의 교육기관 중 ‘1인 이상’. -/
abbrev bound26p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제27조제1항제1호. 특수학교의 학급 및 각급학교의 특수학급 설치 기준 중 ‘1인 이상 4인 이하’. -/
abbrev bound27p1i1 (people : Nat) : Prop :=
  people ≥ 1 ∧ people ≤ 4

/-- 제27조제1항제2호. 특수학교의 학급 및 각급학교의 특수학급 설치 기준 중 ‘1인 이상 6인 이하’. -/
abbrev bound27p1i2 (people : Nat) : Prop :=
  people ≥ 1 ∧ people ≤ 6

/-- 제27조제1항제3호. 특수학교의 학급 및 각급학교의 특수학급 설치 기준 중 ‘1인 이상 7인 이하’. -/
abbrev bound27p1i3 (people : Nat) : Prop :=
  people ≥ 1 ∧ people ≤ 7

/-- 제35조제2항. 대학의 심사청구 등 중 ‘2주 이내’. -/
abbrev bound35p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제35조제4항. 대학의 심사청구 등 중 ‘2주 이내’. -/
abbrev bound35p4 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제36조제1항. 고등학교 과정 이하의 심사청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제2항. 고등학교 과정 이하의 심사청구 중 ‘3개월 이상’. -/
abbrev bound36p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제36조제3항. 고등학교 과정 이하의 심사청구 중 ‘30일 이내’. -/
abbrev bound36p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제6항. 고등학교 과정 이하의 심사청구 중 ‘90일 이내’. -/
abbrev bound36p6 (days : Nat) : Prop :=
  days ≤ 90

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조. 벌칙 중 ‘1년 이하’. -/
abbrev bound38 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2 (item2 item4 item5 : Prop) : Prop :=
  item2 ∨ item4 ∨ item5

/-- 제38조의2. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount38s2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SpecialEducation
