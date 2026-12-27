import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 과학관의 설립ㆍ운영 및 육성에 관한 법률 -/

namespace KoreanLaw.ScienceMuseums

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«과학관» : LegalTerm .scienceMuseums :=
  ⟨"과학관", "제2조제1호", "“과학관”이란 과학기술자료를 수집ㆍ조사ㆍ연구하여 이를 보존ㆍ전시하며, 각종 과학기술교육프로그램을 개설하여 과학기술지식을 보급하는 시설로서 제6조제1항에 따른 과학기술자료, 전문직원 등 등록 요건을 갖춘 시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«과학기술자료» : LegalTerm .scienceMuseums :=
  ⟨"과학기술자료", "제2조제2호", "“과학기술자료”란 기초과학ㆍ응용과학ㆍ산업기술ㆍ과학기술사 및 자연사에 관한 자료와 그 밖에 대통령령으로 정하는 자료로서 과학ㆍ기술에 관한 역사적ㆍ교육적 가치가 있는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국가중요과학기술자료» : LegalTerm .scienceMuseums :=
  ⟨"국가중요과학기술자료", "제2조제3호", "“국가중요과학기술자료”란 과학기술자료 중 국가적 차원의 보존ㆍ관리가 필요한 국내 소재 자료를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«과학기술교육프로그램» : LegalTerm .scienceMuseums :=
  ⟨"과학기술교육프로그램", "제2조제4호", "“과학기술교육프로그램”이란 과학기술지식을 보급하기 위한 각종 경연(競演), 실험ㆍ실습, 강좌ㆍ강연회, 영사회(映寫會) 및 체험ㆍ탐구ㆍ연구 프로그램 등을 말한다."⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«과학관협회» : Institution .scienceMuseums :=
  ⟨"과학관협회", "제22조제1항", .optional, "과학관을 설립ㆍ운영하는 자는 다음 각 호의 사업 추진을 위하여 과학관협회(이하 “협회”라 한다)를 설립할 수 있다.\n1. 과학관 진흥을 위한 연구\n2. 과학관의 운영현황 등 관련 정보의 수집ㆍ관리\n3. 국내외 과학관의 협력ㆍ지원\n4. 그 밖에 과학관의 발전을 위하여 과학기술정보통신부장관이 필요하다고 인정하는 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조의2제1항. 과학관육성 기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제4조의4제3항. 과학관 운영 실태조사. 해당 자료요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제6조의4제4항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
국립과학관법인의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제1항. 과학관육성 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의2제2항. 과학관육성 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제4조의3제1항. 과학관육성 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual4s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조의3제2항. 과학관육성 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual4s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제4조의4제3항. 과학관 운영 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제5항. 등록 중 ‘매년’의 주기. -/
abbrev annual6p5 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제4항. 국립과학관법인의 설립 중 각 호의 결합(모두). -/
abbrev allItems6s2p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제6조의4제1항. 국립과학관법인의 임직원 중 ‘10명 이내’. -/
abbrev bound6s4p1 (people : Nat) : Prop :=
  people ≤ 10

/-- 제12조. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 통보 중 ‘30일 이내’. -/
abbrev bound24 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.ScienceMuseums
