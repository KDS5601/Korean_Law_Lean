import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역신문발전지원 특별법 -/

namespace KoreanLaw.LocalNewspapers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«지역신문» : LegalTerm .localNewspapers :=
  ⟨"지역신문", "제2조", "이 법에서 “지역신문”이란 「신문 등의 진흥에 관한 법률」 제2조제1호에 해당하는 신문으로서 일부 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도 또는 시ㆍ군ㆍ자치구 지역을 주된 보급지역으로 하는 신문을 말한다."⟩

/-- 제7조. 설치 선언. -/
def «설치».«지역신문발전위원회» : Institution .localNewspapers :=
  ⟨"지역신문발전위원회", "제7조", .required, "지역신문의 발전을 지원하기 위하여 문화체육관광부에 지역신문발전위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 지역신문의 발전지원계획 수립. 3년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 3 ∧ drawnUp ∧ implemented

/-- 제11조제2항. 위원회의 회의 등의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제18조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
위원회의 위원 중에서 공무원이 아닌 사람과 제14조 및 제19조에 따라 권한을 위탁받은 사무에 종사하는 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 지역신문의 발전지원계획 수립 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제2항. 지역신문의 발전지원계획 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제1항. 위원회의 구성 중 ‘9명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제8조제2항제3호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound8p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제8조제5항. 위원회의 구성 중 ‘30일 이내’. -/
abbrev bound8p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조의2. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제2항. 위원회의 회의 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes11p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제16조제1항. 기금의 지원 등 중 각 호의 결합(모두). -/
abbrev allItems16p1 (item1 item2 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item4

/-- 제16조제1항제1호. 기금의 지원 등 중 ‘1년 이상’. -/
abbrev bound16p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조제1항제2호. 기금의 지원 등 중 ‘2분의 1 이상’. -/
abbrev ratio16p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제17조제2항. 공표 및 결과보고서 중 ‘3개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제20조제1항. 벌칙 등 중 ‘5년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제20조제1항. 벌칙 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제20조제2항. 벌칙 등 중 ‘1년 이하’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제2항. 벌칙 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.LocalNewspapers
