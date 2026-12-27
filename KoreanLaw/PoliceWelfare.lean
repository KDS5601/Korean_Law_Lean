import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경찰공무원 보건안전 및 복지 기본법 -/

namespace KoreanLaw.PoliceWelfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«경찰공무원» : LegalTerm .policeWelfare :=
  ⟨"경찰공무원", "제2조제1호", "\"경찰공무원\"이란 「경찰공무원법」 제3조에 따른 경찰공무원을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«위험직무공상경찰공무원» : LegalTerm .policeWelfare :=
  ⟨"위험직무공상경찰공무원", "제2조제1호의2", "\"위험직무공상경찰공무원\"이란 생명과 신체에 대한 고도의 위험을 무릅쓰고 「공무원연금법」 제3조제1항제2호 각 목에 해당하는 위험한 직무를 수행하다가 질병에 걸리거나 부상을 입은 경찰공무원을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«경찰공무원 가족» : LegalTerm .policeWelfare :=
  ⟨"경찰공무원 가족", "제2조제2호", "\"경찰공무원 가족\"이란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 배우자\n나. 본인 및 배우자의 직계존비속"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«복지시설» : LegalTerm .policeWelfare :=
  ⟨"복지시설", "제2조제3호", "\"복지시설\"이란 경찰공무원의 복지를 증진하기 위하여 운영되는 다음 각 목의 시설을 말한다.\n가. 경찰관서(해양경찰관서를 포함한다)의 구내식당, 매점, 휴게실, 주유소\n나. 보육시설, 주거시설\n다. 수련원, 연수원\n라. 경찰공무원 및 그 가족의 여가나 문화활동을 위한 시설\n마. 그 밖에 경찰공무원의 복지를 위한 시설"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«체육시설» : LegalTerm .policeWelfare :=
  ⟨"체육시설", "제2조제4호", "\"체육시설\"이란 경찰공무원의 체력을 유지ㆍ향상시키기 위하여 운영되는 시설을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«경찰공무원 보건안전 및 복지증진 정책심의위원회» : Institution .policeWelfare :=
  ⟨"경찰공무원 보건안전 및 복지증진 정책심의위원회", "제7조제1항", .required, "경찰공무원에 대한 보건안전 및 복지증진 정책의 수립과 그 시행 등에 관한 사항을 심의하기 위하여 경찰청 및 해양경찰청이 공동으로 운영하는 경찰공무원 보건안전 및 복지증진 정책심의위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제7조제5항. 설치 선언. -/
def «설치».«분과위원회» : Institution .policeWelfare :=
  ⟨"분과위원회", "제7조제5항", .optional, "위원회 소관 사무를 전문적으로 심의하기 위하여 경찰 및 해양경찰별로 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 다른 법률과의 관계. -/
abbrev applicability (policeHealthOrWelfare specialRule thisActApplies : Prop) : Prop :=
  policeHealthOrWelfare ∧ ¬ specialRule → thisActApplies

/-- 제5조제1항. 경찰공무원 보건안전 및 복지증진 기본계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound5p1 (years : Nat) : Prop := years = 5

/-- 제5조제3항. 경찰공무원 보건안전 및 복지증진 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items5p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제4항. 경찰공무원 보건안전 및 복지증진 기본계획의 수립 등 중 주기 ‘매년’. -/
def intervalYears5p4 : Nat := 1

/-- 제6조제1항. 현황조사. -/
abbrev survey (policeChief coastGuardChief surveyConducted resultsInPlan : Prop) : Prop :=
  (policeChief ∨ coastGuardChief) → surveyConducted ∧ resultsInPlan

/-- 제6조제1항. 현황조사 중 수치 기준 ‘5년마다’. -/
abbrev bound6p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 경찰공무원 보건안전 및 복지증진 정책심의위원회 중 수치 기준 ‘22명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop := people ≤ 22

end KoreanLaw.PoliceWelfare
