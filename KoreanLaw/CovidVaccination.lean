import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 코로나바이러스감염증-19 예방접종 피해보상 등에 관한 특별법 -/

namespace KoreanLaw.CovidVaccination

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«코로나19 예방접종» : LegalTerm .covidVaccination :=
  ⟨"코로나19 예방접종", "제2조제1호", "“코로나19 예방접종”이란 코로나바이러스감염증-19의 발생 및 유행을 예방하기 위하여 「감염병의 예방 및 관리에 관한 법률」 제25조에 따라 2021년 2월 26일부터 2024년 6월 30일까지 전 국민에게 실시한 임시예방접종을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«예방접종 후 이상반응» : LegalTerm .covidVaccination :=
  ⟨"예방접종 후 이상반응", "제2조제2호", "“예방접종 후 이상반응”이란 코로나19 예방접종 후 그 예방접종으로 인하여 발생할 수 있는 모든 증상 또는 질병으로서 해당 예방접종과 시간적 개연성이 있는 것을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«코로나19 예방접종 피해보상위원회» : Institution .covidVaccination :=
  ⟨"코로나19 예방접종 피해보상위원회", "제7조제1항", .required, "제5조에 따른 피해보상에 관한 사항을 심의ㆍ의결하기 위하여 질병관리청장 소속으로 코로나19 예방접종 피해보상위원회(이하 “보상위원회”라 한다)를 둔다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«코로나19 예방접종 피해보상 재심위원회» : Institution .covidVaccination :=
  ⟨"코로나19 예방접종 피해보상 재심위원회", "제15조제1항", .required, "제14조에 따른 이의신청건을 심의ㆍ의결하기 위하여 질병관리청장 소속으로 코로나19 예방접종 피해보상 재심위원회(이하 “재심위원회”라 한다)를 둔다. 이 경우 보상위원회 위원을 재심위원회 위원으로 위촉하는 경우에는 재심위원회 위원 정수의 3분의 1 미만으로 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제5항. 코로나19 예방접종 피해보상위원회의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제3항제1호. 코로나19 예방접종 피해보상위원회 중 ‘5년 이상’. -/
abbrev bound7p3i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제3항제2호. 코로나19 예방접종 피해보상위원회 중 ‘5년 이상’. -/
abbrev bound7p3i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제3항제3호. 코로나19 예방접종 피해보상위원회 중 ‘5년 이상’. -/
abbrev bound7p3i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제3항제4호. 코로나19 예방접종 피해보상위원회 중 ‘5년 이상’. -/
abbrev bound7p3i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제5항. 코로나19 예방접종 피해보상위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes7p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제9조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제1항. 피해보상의 결정 중 ‘120일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop :=
  days ≤ 120

/-- 제12조제1항. 피해보상의 결정 중 ‘120일 이내’. -/
abbrev bound12p1n2 (days : Nat) : Prop :=
  days ≤ 120

/-- 제13조제2항. 피해보상의 결정과정에서의 통지 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 결정에 대한 이의신청 중 ‘90일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제15조제1항. 코로나19 예방접종 피해보상 재심위원회 중 ‘3분의 1 미만’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part < 1 * base

/-- 제15조제2항. 코로나19 예방접종 피해보상 재심위원회 중 ‘5년 이상’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제15조제2항. 코로나19 예방접종 피해보상 재심위원회 중 ‘7년 이상’. -/
abbrev bound15p2n2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제19조. 벌칙 중 ‘3년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.CovidVaccination
