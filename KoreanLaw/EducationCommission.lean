import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가교육위원회 설치 및 운영에 관한 법률 -/

namespace KoreanLaw.EducationCommission

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 설치 선언. -/
def «설치».«국가교육위원회» : Institution .educationCommission :=
  ⟨"국가교육위원회", "제2조제1항", .required, "사회적 합의에 기반한 교육비전, 중장기 정책 방향 및 교육제도 개선 등에 관한 국가교육발전계획 수립, 교육정책에 대한 국민의견 수렴ㆍ조정 등에 관한 업무를 수행하기 위하여 대통령 소속으로 국가교육위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«국민참여위원회» : Institution .educationCommission :=
  ⟨"국민참여위원회", "제16조제1항", .required, "사회 각계의 의견을 폭넓게 수용하고 시민 참여와 사회적 합의에 기반하여 그 소관 사무를 추진하기 위하여 위원회 소속으로 국민참여위원회를 둔다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«전문위원회» : Institution .educationCommission :=
  ⟨"전문위원회", "제17조제1항", .optional, "위원회는 그 소관 사무에 관하여 실무적인 자문이나 심의ㆍ의결 사항에 관한 사전검토 등을 위하여 필요한 경우에는 위원회 소속으로 전문위원회를 둘 수 있다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«특별위원회» : Institution .educationCommission :=
  ⟨"특별위원회", "제18조제1항", .optional, "위원회는 긴급하고 중요한 교육의제를 심의ㆍ의결하기 위하여 사전검토 또는 자문 등이 필요한 경우로서 위원장 또는 위원 3명 이상의 요구가 있는 때에는 재적위원 과반수의 동의를 얻어 기한을 정하여 위원회 소속으로 특별위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 국가교육위원회 총원과 위원장을 포함한 상임위원 수. -/
abbrev composition (total standingMembers chairs : Nat) : Prop :=
  total = 21 ∧ standingMembers = 3 ∧ chairs = 1

/-- 제3조제5항. 국회 추천 인원 중 학생 또는 청년과 학부모의 각각의 최소 인원. -/
abbrev nominees (studentsOrYouth parents : Nat) : Prop :=
  2 ≤ studentsOrYouth ∧ 2 ≤ parents

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제3조제2항제1호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound3p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제3조제2항제2호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound3p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제3조제2항제4호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound3p2i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제3조제3항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제3조제5항. 위원회의 구성 중 ‘2명 이상’. -/
abbrev bound3p5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제3조제5항. 위원회의 구성 중 ‘2명 이상’. -/
abbrev bound3p5n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제5조제2항. 위원의 임기 중 ‘60일 이내’. -/
abbrev bound5p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제6조제2항. 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 국가교육발전계획 수립 등 중 ‘10년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 10

/-- 제11조제6항. 국가교육발전계획 수립 등 중 ‘매년’의 주기. -/
abbrev annual11p6 (years : Nat) : Prop :=
  years = 1

/-- 제11조제7항. 국가교육발전계획 수립 등 중 ‘매년’의 주기. -/
abbrev annual11p7 (years : Nat) : Prop :=
  years = 1

/-- 제13조제1항. 교육정책에 대한 국민의견 수렴ㆍ조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 회의 중 ‘4분의 1 이상’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제18조제1항. 특별위원회 중 ‘3명 이상’. -/
abbrev bound18p1 (people : Nat) : Prop :=
  people ≥ 3

end KoreanLaw.EducationCommission
