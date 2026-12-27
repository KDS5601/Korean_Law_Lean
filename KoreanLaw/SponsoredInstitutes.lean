import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률 -/

namespace KoreanLaw.SponsoredInstitutes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«정부출연연구기관» : LegalTerm .sponsoredInstitutes :=
  ⟨"정부출연연구기관", "제2조", "이 법에서 \"정부출연연구기관\"이란 정부가 출연하고 연구를 주된 목적으로 하는 기관을 말한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«연구회» : Institution .sponsoredInstitutes :=
  ⟨"연구회", "제18조제1항", .required, "연구기관을 지원ㆍ육성하고 체계적으로 관리하기 위하여 연구회를 설립한다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«기획평가위원회» : Institution .sponsoredInstitutes :=
  ⟨"기획평가위원회", "제25조제1항", .optional, "연구기관 간의 기능 조정업무와 연구기관에 대한 평가업무를 지원하고, 연구 분야의 장기 발전 방향에 대한 자문에 응하기 위하여 연구회에 관련 분야 전문가 등으로 구성되는 기획평가위원회를 둘 수 있다."⟩

/-- 제25조제2항. 설치 선언. -/
def «설치».«경영협의회» : Institution .sponsoredInstitutes :=
  ⟨"경영협의회", "제25조제2항", .optional, "연구회의 주요 정책 결정에 관한 자문에 응하기 위하여 연구회에 이사장, 이사와 연구기관의 원장으로 구성되는 경영협의회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제2항. 국무총리의 의견서 검토와 다음 사업연도 예산요구기준 통보 및 연구회의 연구기관 전달. -/
abbrev budgetGuidance (reviewed councilByApr15 relayed : Prop) : Prop :=
  reviewed ∧ councilByApr15 ∧ relayed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems9p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제12조제6항. 임원의 선임 및 임기 중 ‘3분의 2 이상’. -/
abbrev ratio12p6 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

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

/-- 제23조의2. 연구회 임원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조. 비밀 유지의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의2제2항. 정치적 중립 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조. 벌칙 중 ‘2년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SponsoredInstitutes
