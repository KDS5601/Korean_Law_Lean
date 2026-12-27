import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국립대학법인 서울대학교 설립ㆍ운영에 관한 법률 -/

namespace KoreanLaw.SeoulUniversity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제17조제1항. 설치 선언. -/
def «설치».«학사위원회» : Institution .seoulUniversity :=
  ⟨"학사위원회", "제17조제1항", .required, "국립대학법인 서울대학교에 교육과 연구에 관한 다음 각 호의 사항을 심의하기 위하여 학사위원회를 둔다.\n1. 제32조에 따른 연도별 대학운영계획 중 교육 및 연구와 관련된 사항\n2. 학생의 입학과 졸업에 관한 사항\n3. 교원 인사에 관한 사항\n4. 교수평가와 연구에 관한 사항\n5. 교육과정, 성적 및 학위 등 학사 관리에 관한 사항\n6. 그 밖에 총장 또는 이사회가 교육 및 연구와 관련하여 심의를 요구하는 사항"⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«재경위원회» : Institution .seoulUniversity :=
  ⟨"재경위원회", "제18조제1항", .required, "국립대학법인 서울대학교에 재무경영에 관한 다음 각 호의 사항을 심의하기 위하여 재경위원회를 둔다.\n1. 제32조에 따른 연도별 대학운영계획 중 재무경영과 관련된 사항\n2. 예산 및 결산에 관한 사항\n3. 입학금과 수업료 등 학생의 금전적 부담에 관한 사항\n4. 정관으로 정하는 주요 사업의 투자계획에 관한 사항\n5. 정관으로 정하는 수익사업에 관한 사항\n6. 채무부담행위에 관한 사항\n7. 재정의 부담을 수반하는 규정의 제정 및 개정에 관한 사항\n8. 회계 규정의 제정 및 개정에 관한 사항\n9. 임원과 교직원의 보수 및 퇴직수당 지급기준에 관한 사항\n10. 그 밖에 총장 또는 이사회가 대학의 재무경영과 관련하여 심의를 요구하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제2항. 감사의 임기와 중임 금지. -/
abbrev auditor (years reappointments : Nat) : Prop :=
  years = 3 ∧ reappointments = 0

/-- 제35조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
국립대학법인 서울대학교의 임원 및 교직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제4조제2항. 정관 중 ‘3분의 2 이상’. -/
abbrev ratio4p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제5조. 임원 중 ‘7명 이상 15명 이하’. -/
abbrev bound5 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제7조제2항. 총장의 선출 중 ‘30명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제8조제1항. 부총장 등 중 ‘2명 이상’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제9조제1항. 이사 중 ‘2분의 1 이상’. -/
abbrev ratio9p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제11조제2항. 이사회의 소집 중 ‘20일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제11조제2항. 이사회의 소집 중 ‘3분의 1 이상’. -/
abbrev ratio11p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제15조의3제3항. 양성평등을 위한 임용계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle15s3p3 (years : Nat) : Prop :=
  years = 3

/-- 제15조의3제3항. 양성평등을 위한 임용계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual15s3p3 (years : Nat) : Prop :=
  years = 1

/-- 제15조의3제4항. 양성평등을 위한 임용계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual15s3p4 (years : Nat) : Prop :=
  years = 1

/-- 제16조제1항제4호. 평의원회 중 ‘4분의 1 이상’. -/
abbrev ratio16p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제16조제2항. 평의원회 중 ‘50명 이내’. -/
abbrev bound16p2 (people : Nat) : Prop :=
  people ≤ 50

/-- 제17조제2항. 학사위원회 중 ‘25명 이상 35명 이하’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≥ 25 ∧ people ≤ 35

/-- 제18조제2항. 재경위원회 중 ‘25명 이상 35명 이하’. -/
abbrev bound18p2 (people : Nat) : Prop :=
  people ≥ 25 ∧ people ≤ 35

/-- 제18조제2항. 재경위원회 중 ‘3분의 1 이상’. -/
abbrev ratio18p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제26조제2항. 예산 및 결산 등 중 ‘20일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제30조제1항. 국가 및 지방자치단체의 지원 방법 등 중 ‘매년’의 주기. -/
abbrev annual30p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조제2항. 국가 및 지방자치단체의 지원 방법 등 중 ‘매년’의 주기. -/
abbrev annual30p2 (years : Nat) : Prop :=
  years = 1

/-- 제31조제1항. 국립대학의 사회적 책무 및 국가의 지원 중 ‘매년’의 주기. -/
abbrev annual31p1 (years : Nat) : Prop :=
  years = 1

/-- 제32조제2항. 대학운영계획의 수립ㆍ평가 및 국가의 지원 중 ‘매년’의 주기. -/
abbrev annual32p2 (years : Nat) : Prop :=
  years = 1

/-- 제37조제1항. 과태료 등 중 ‘500만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SeoulUniversity
