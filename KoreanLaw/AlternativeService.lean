import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대체역의 편입 및 복무 등에 관한 법률 -/

namespace KoreanLaw.AlternativeService

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제4조제1항. 설치 선언. -/
def «설치».«대체역 심사위원회» : Institution .alternativeService :=
  ⟨"대체역 심사위원회", "제4조제1항", .required, "편입신청 등을 심사ㆍ의결하기 위하여 병무청장 소속으로 대체역 심사위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«사전심사 위원회» : Institution .alternativeService :=
  ⟨"사전심사 위원회", "제7조제1항", .optional, "위원회는 제4조제2항제1호에 따른 사항에 대한 사전심사를 위하여 위원회 내에 사전심사 위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조의2제2항. 복무중단 통산 상한과 소관 중앙행정기관장이 복무 곤란을 인정한 경우 치료기간만큼의 추가 중단. -/
abbrev suspension (medicallyRecognized : Prop) (ordinaryMonths extraMonths treatmentMonths : Nat) :
    Prop :=
  ordinaryMonths ≤ 24 ∧ (extraMonths > 0 → medicallyRecognized ∧ extraMonths ≤ treatmentMonths)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 대체역 편입신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제4항. 대체역 편입신청 중 ‘2회 이상’. -/
abbrev bound3p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제5조제1항. 위원회의 구성 및 운영 중 ‘3명 이내’. -/
abbrev bound5p1 (people : Nat) : Prop :=
  people ≤ 3

/-- 제5조제2항. 위원회의 구성 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제2항제1호. 위원회의 구성 및 운영 중 ‘10년 이상’. -/
abbrev bound5p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조제2항제2호. 위원회의 구성 및 운영 중 ‘10년 이상’. -/
abbrev bound5p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조제2항제3호. 위원회의 구성 및 운영 중 ‘10년 이상’. -/
abbrev bound5p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조제2항제4호. 위원회의 구성 및 운영 중 ‘10년 이상’. -/
abbrev bound5p2i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조제2항제5호. 위원회의 구성 및 운영 중 ‘10년 이상’. -/
abbrev bound5p2i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조제5항. 위원회의 구성 및 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes5p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제9조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제1항. 위원회의 결정 중 ‘90일 이내’. -/
abbrev bound13p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제13조제1항. 위원회의 결정 중 ‘60일 이내’. -/
abbrev bound13p1n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제14조제1항. 위원회의 각하 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제23조. 대체복무요원의 신상변동 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조. 대체복무요원의 신상변동 통지 중 ‘14일 이내’. -/
abbrev bound23 (days : Nat) : Prop :=
  days ≤ 14

/-- 제24조제2항. 대체복무요원의 연장복무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제1항. 대체역 편입 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제25조제1항제2호. 대체역 편입 취소 중 ‘8일 이상’. -/
abbrev bound25p1i2 (days : Nat) : Prop :=
  days ≥ 8

/-- 제25조제1항제3호. 대체역 편입 취소 중 ‘4회 이상’. -/
abbrev bound25p1i3 (times : Nat) : Prop :=
  times ≥ 4

/-- 제25조제1항제3호. 대체역 편입 취소 중 ‘8회 이상’. -/
abbrev bound25p1i3n2 (times : Nat) : Prop :=
  times ≥ 8

/-- 제26조제1항. 예비군대체복무 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 예비군대체복무 중 ‘30일 이내’. -/
abbrev bound26p1 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.AlternativeService
