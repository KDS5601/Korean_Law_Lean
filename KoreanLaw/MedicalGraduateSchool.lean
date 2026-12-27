import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국립의학전문대학원 설립 및 운영에 관한 법률 -/

namespace KoreanLaw.MedicalGraduateSchool

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제25조제1항. 설치 선언. -/
def «설치».«교원인사위원회» : Institution .medicalGraduateSchool :=
  ⟨"교원인사위원회", "제25조제1항", .required, "국립의학전문대학원에 교원의 임용 등 인사에 관한 중요 사항을 심의하기 위하여 교원인사위원회를 둔다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«학사위원회» : Institution .medicalGraduateSchool :=
  ⟨"학사위원회", "제29조제1항", .required, "국립의학전문대학원은 학사 운영에 관한 다음 각 호의 사항을 심의하기 위하여 총장을 위원장으로 하는 학사위원회를 둔다.\n1. 학생의 입학과 졸업에 관한 사항\n2. 교원 인사에 관한 사항\n3. 교수평가와 연구에 관한 사항\n4. 교육과정, 성적 및 학위 등 학사 관리에 관한 사항\n5. 그 밖에 총장 또는 이사회가 교육 및 연구와 관련하여 심의를 요구하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조제2항. 학사위원회 전임교원 임명 요건과 제8조제2항제5호 이사 추천 위원의 최소 인원. -/
abbrev committee (fullTime boardRecommended chairAppointed : Prop) (members nominated : Nat) : Prop
    :=
  fullTime ∧ boardRecommended ∧ chairAppointed ∧ members ≤ 9 ∧ nominated ≤ members ∧ nominated ≥ 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16

/-- 제6조제1항. 임원 중 ‘10명 이상 15명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 15

/-- 제9조제4항. 이사회 중 ‘20일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제9조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio9p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제12조제1항제5호. 평의원회 중 ‘3분의 1 이상’. -/
abbrev ratio12p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제12조제2항. 평의원회 중 ‘11명 이상’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≥ 11

/-- 제20조제1항. 국가의 재정 지원 중 ‘매년’의 주기. -/
abbrev annual20p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제2항. 양성평등을 위한 임용계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle23p2 (years : Nat) : Prop :=
  years = 3

/-- 제23조제2항. 양성평등을 위한 임용계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual23p2 (years : Nat) : Prop :=
  years = 1

/-- 제24조제3항. 교원의 임면 중 ‘15일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제24조제6항. 교원의 임면 중 ‘30일 이내’. -/
abbrev bound24p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조제2항. 학사위원회 중 ‘9명 이내’. -/
abbrev bound29p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제29조제2항. 학사위원회 중 ‘2명 이상’. -/
abbrev bound29p2n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제32조제2항. 학비등의 지원 중단 및 반환 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제2항제2호. 학비등의 지원 중단 및 반환 등 중 ‘3년 이내’. -/
abbrev bound32p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제1항. 의무복무기관의 지정 중 ‘매년’의 주기. -/
abbrev annual36p1 (years : Nat) : Prop :=
  years = 1

/-- 제37조제1항. 의무복무기관에의 배치 등 중 ‘매년’의 주기. -/
abbrev annual37p1 (years : Nat) : Prop :=
  years = 1

/-- 제42조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제2항. 면허정지 등 중 ‘3회 이상’. -/
abbrev bound43p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제49조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.MedicalGraduateSchool
