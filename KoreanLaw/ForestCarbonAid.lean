import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 개발도상국 산림을 통한 온실가스 배출 감축 및 탄소 축적 증진 지원에 관한 법률 -/

namespace KoreanLaw.ForestCarbonAid

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«개발도상국» : LegalTerm .forestCarbonAid :=
  ⟨"개발도상국", "제2조제1호", "“개발도상국”이란 「국제개발협력기본법」 제2조제2호에 따른 국가를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국외산림탄소축적증진» : LegalTerm .forestCarbonAid :=
  ⟨"국외산림탄소축적증진", "제2조제2호", "“국외산림탄소축적증진”이란 개발도상국에서 산림전용 및 산림황폐화를 방지하기 위한 온실가스 배출 저감 활동, 산림의 보전 활동, 지속가능한 산림 관리 및 탄소 축적 증진 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국외산림탄소축적증진 사업» : LegalTerm .forestCarbonAid :=
  ⟨"국외산림탄소축적증진 사업", "제2조제3호", "“국외산림탄소축적증진 사업”이란 국외산림탄소축적증진을 목적으로 하는 다음 각 목의 사업을 말한다.\n가. 산림전용 방지에 관한 사업\n나. 산림의 황폐화 방지에 관한 사업\n다. 산림의 보전에 관한 사업\n라. 지속가능한 산림관리에 관한 사업\n마. 산림 탄소 축적 증진에 관한 사업\n바. 「탄소흡수원 유지 및 증진에 관한 법률」 제2조제2호에 따른 신규조림에 관한 사업\n사. 「탄소흡수원 유지 및 증진에 관한 법률」 제2조제3호에 따른 재조림에 관한 사업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국외산림탄소축적증진 사업자» : LegalTerm .forestCarbonAid :=
  ⟨"국외산림탄소축적증진 사업자", "제2조제4호", "“국외산림탄소축적증진 사업자”란 제9조에 따라 국외산림탄소축적증진 사업계획을 신고한 자를 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«국외산림탄소축적증진지원센터» : Institution .forestCarbonAid :=
  ⟨"국외산림탄소축적증진지원센터", "제12조제1항", .optional, "산림청장은 국외산림탄소축적증진 사업의 활성화와 사업자를 지원하기 위하여 필요한 경우 국외에 국외산림탄소축적증진지원센터(이하 “지원센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«국외산림탄소축적증진협회» : Institution .forestCarbonAid :=
  ⟨"국외산림탄소축적증진협회", "제18조제1항", .optional, "사업자는 국외산림탄소축적증진 분야의 발전을 위하여 산림청장의 인가를 받아 국외산림탄소축적증진협회(이하 이 조에서 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 국외산림탄소축적증진 종합계획의 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 국외산림탄소축적증진 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 국외산림탄소축적증진 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제5조제4항. 국외산림탄소축적증진 종합계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 국회 보고 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 국외산림탄소축적증진 실태조사등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제2항. 국외산림탄소축적증진 사업자의 신고 중 ‘30일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제4항. 국외산림탄소축적증진 사업자의 신고 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제2항. 국외산림탄소축적증진 사업자에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.ForestCarbonAid
