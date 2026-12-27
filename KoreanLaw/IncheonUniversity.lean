import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국립대학법인 인천대학교 설립ㆍ운영에 관한 법률 -/

namespace KoreanLaw.IncheonUniversity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제16조제1항. 설치 선언. -/
def «설치».«교육연구위원회» : Institution .incheonUniversity :=
  ⟨"교육연구위원회", "제16조제1항", .required, "국립대학법인 인천대학교에 교육과 연구에 관한 다음 각 호의 사항을 심의하기 위하여 교육연구위원회를 둔다.\n1. 학생의 입학과 졸업에 관한 사항\n2. 교원 인사에 관한 사항\n3. 교수 평가와 연구에 관한 사항\n4. 교육과정ㆍ성적 및 학위 등 학사관리에 관한 사항\n5. 제30조에 따른 연도별 대학운영계획 중 교육 및 연구와 관련된 사항\n6. 그 밖에 총장 또는 이사회가 교육 및 연구와 관련하여 심의를 요구하는 사항"⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«재무경영위원회» : Institution .incheonUniversity :=
  ⟨"재무경영위원회", "제17조제1항", .required, "국립대학법인 인천대학교에 재무경영에 관한 다음 각 호의 사항을 심의하기 위하여 재무경영위원회를 둔다.\n1. 예산과 결산에 관한 사항\n2. 입학금, 수업료 등 학생의 금전적 부담에 관한 사항\n3. 제30조에 따른 연도별 대학운영계획 중 재무경영과 관련된 사항\n4. 정관으로 정하는 주요 사업의 투자계획과 수익사업에 관한 사항\n5. 채무부담행위에 관한 사항\n6. 재정적 부담을 수반하는 사항에 관한 규정의 제정 및 개정에 관한 사항\n7. 회계 규정의 제정 및 개정에 관한 사항\n8. 임원과 교직원의 보수 및 퇴직수당 지급기준에 관한 사항\n9. 그 밖에 총장 또는 이사회가 대학의 재무경영과 관련하여 심의를 요구하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제4항. 이사장의 이사회 소집 재량과 총장·재적이사·제13조제4항 감사 요구 시 소집 의무. -/
abbrev meeting (needed mayCall presidentRequest auditorRequest called : Prop) (directors requests :
    Nat) : Prop :=
  (needed → mayCall) ∧ (presidentRequest ∨ (directors > 0 ∧ 3 * requests ≥ directors) ∨
    auditorRequest → called)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제5조제2항. 정관 중 ‘3분의 2 이상’. -/
abbrev ratio5p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제6조의2제3항. 양성평등을 위한 임용계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle6s2p3 (years : Nat) : Prop :=
  years = 3

/-- 제6조의2제3항. 양성평등을 위한 임용계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제4항. 양성평등을 위한 임용계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6s2p4 (years : Nat) : Prop :=
  years = 1

/-- 제8조제3항. 총장 등 중 ‘3명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 3

/-- 제8조제4항. 총장 등 중 ‘15명 이내’. -/
abbrev bound8p4 (people : Nat) : Prop :=
  people ≤ 15

/-- 제9조제1항. 부총장 등 중 ‘1명 이상’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제10조제1항. 이사 중 ‘2분의 1 이상’. -/
abbrev ratio10p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제11조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio11p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제15조제1항제4호. 평의원회 중 ‘4분의 1 이상’. -/
abbrev ratio15p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제15조제2항. 평의원회 중 ‘30명 이내’. -/
abbrev bound15p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제16조제2항. 교육연구위원회 중 ‘15명 이상 20명 이하’. -/
abbrev bound16p2 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 20

/-- 제17조제2항. 재무경영위원회 중 ‘15명 이상 20명 이하’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 20

/-- 제17조제2항. 재무경영위원회 중 ‘3분의 1 이상’. -/
abbrev ratio17p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제25조제2항. 예산ㆍ결산 등 중 ‘20일 이내’. -/
abbrev bound25p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제28조제2항. 국가 및 지방자치단체의 재정지원 등 중 ‘매년’의 주기. -/
abbrev annual28p2 (years : Nat) : Prop :=
  years = 1

/-- 제28조제3항. 국가 및 지방자치단체의 재정지원 등 중 ‘매년’의 주기. -/
abbrev annual28p3 (years : Nat) : Prop :=
  years = 1

/-- 제29조제1항. 국립대학법인의 사회적 책무 및 국가의 지원 중 ‘매년’의 주기. -/
abbrev annual29p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조제2항. 대학운영계획의 수립 및 평가 중 ‘매년’의 주기. -/
abbrev annual30p2 (years : Nat) : Prop :=
  years = 1

/-- 제34조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.IncheonUniversity
