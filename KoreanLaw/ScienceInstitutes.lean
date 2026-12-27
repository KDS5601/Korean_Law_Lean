import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률 -/

namespace KoreanLaw.ScienceInstitutes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«과학기술분야 정부출연연구기관» : LegalTerm .scienceInstitutes :=
  ⟨"과학기술분야 정부출연연구기관", "제2조", "이 법에서 “과학기술분야 정부출연연구기관”이란 정부가 출연하고 과학기술분야의 연구를 주된 목적으로 하는 기관을 말한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«연구회» : Institution .scienceInstitutes :=
  ⟨"연구회", "제18조제1항", .required, "과학기술정보통신부장관은 연구기관을 지원ㆍ육성하고 체계적으로 관리하기 위하여 연구회를 설립한다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«기획평가위원회» : Institution .scienceInstitutes :=
  ⟨"기획평가위원회", "제25조제1항", .optional, "연구기관 간의 기능 조정업무와 연구기관에 대한 평가업무를 지원하고, 연구기관의 장기 발전방향에 대한 자문에 응하게 하기 위하여 연구회에 관련 분야 전문가 등으로 구성되는 기획평가위원회를 둘 수 있다."⟩

/-- 제25조제2항. 설치 선언. -/
def «설치».«경영협의회» : Institution .scienceInstitutes :=
  ⟨"경영협의회", "제25조제2항", .optional, "연구회의 주요 정책 결정에 관한 자문에 응하게 하기 위하여 연구회에 이사장ㆍ이사와 연구기관의 원장으로 구성되는 경영협의회를 둘 수 있다."⟩

/-- 제25조제3항. 설치 선언. -/
def «설치».«연구개발전략위원회» : Institution .scienceInstitutes :=
  ⟨"연구개발전략위원회", "제25조제3항", .optional, "연구기관의 연구 기획 및 협동ㆍ융합연구 추진방향에 대한 자문에 응하게 하기 위하여 연구회에 연구기관 직원 및 관련 분야 전문가로 구성되는 연구개발전략위원회를 둘 수 있다."⟩

/-- 제33조제4항. 설치 선언. -/
def «설치».«운영위원회» : Institution .scienceInstitutes :=
  ⟨"운영위원회", "제33조제4항", .required, "대학원대학의 교원 임명 등 대통령령으로 정하는 운영에 관한 중요 사항을 심의ㆍ의결하기 위하여 대학원대학에 연구회 및 제1항에 따른 연구기관의 임원 등이 참여하는 운영위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제2항. 연구기관의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제35조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
연구기관 및 연구회의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 국유ㆍ공유재산의 사용허가ㆍ대부 및 양여 등의 특례 중 ‘20년 이내’. -/
abbrev bound7p2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제7조제4항. 국유ㆍ공유재산의 사용허가ㆍ대부 및 양여 등의 특례 중 ‘20년 이내’. -/
abbrev bound7p4 (years : Nat) : Prop :=
  years ≤ 20

/-- 제9조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems9p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제13조제1항. 예산 및 사업계획의 승인 등 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제2항. 예산 및 사업계획의 승인 등 중 ‘매년’의 주기. -/
abbrev annual13p2 (years : Nat) : Prop :=
  years = 1

/-- 제17조제1항. 연구기관의 해산 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems20p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제22조제1항. 임원과 그 직무 중 ‘20명 이내’. -/
abbrev bound22p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제23조의2. 임원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조제4항. 연구기관의 평가 중 ‘30일 이내’. -/
abbrev bound28p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제4항. 연구기관의 평가 중 ‘60일 이내’. -/
abbrev bound28p4n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제35조의2. 수사기관 등의 수사 개시 통보 중 ‘10일 이내’. -/
abbrev bound35s2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제36조. 벌칙 중 ‘2년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제37조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ScienceInstitutes
