import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 원전비리 방지를 위한 원자력발전사업자등의 관리ㆍ감독에 관한 법률 -/

namespace KoreanLaw.NuclearOperators

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«원자력발전산업» : LegalTerm .nuclearOperators :=
  ⟨"원자력발전산업", "제2조제1호", "“원자력발전산업”이란 원자력발전소를 이용한 전기의 생산, 원자력발전소의 설계ㆍ건설ㆍ정비ㆍ해체ㆍ수출 또는 원자력발전연료의 제조ㆍ공급과 관련된 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«원자력발전사업자» : LegalTerm .nuclearOperators :=
  ⟨"원자력발전사업자", "제2조제2호", "“원자력발전사업자”란 「전기사업법」 제2조제4호에 따른 발전사업자 중 원자력발전소를 이용하여 전기를 생산하는 사업을 영위하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관련사업자» : LegalTerm .nuclearOperators :=
  ⟨"관련사업자", "제2조제3호", "“관련사업자”란 원자력발전소의 설계ㆍ건설ㆍ정비ㆍ해체ㆍ수출 또는 원자력발전연료의 제조ㆍ공급사업의 전부 또는 일부를 영위하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«원자력발전공공기관» : LegalTerm .nuclearOperators :=
  ⟨"원자력발전공공기관", "제2조제4호", "“원자력발전공공기관”이란 원자력발전사업자와 관련사업자 중 「공공기관의 운영에 관한 법률」에 따라 공공기관으로 지정된 기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«협력업체» : LegalTerm .nuclearOperators :=
  ⟨"협력업체", "제2조제5호", "“협력업체”란 원자력발전공공기관이 아닌 관련사업자로서 원자력발전공공기관에 물품ㆍ용역을 공급하거나 공사를 도급받아 수행하는 자를 말한다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«원자력발전산업 정책협의회» : Institution .nuclearOperators :=
  ⟨"원자력발전산업 정책협의회", "제23조제1항", .optional, "정부는 다음 각 호의 사항을 협의하기 위하여 원자력발전산업 정책협의회(이하 “정책협의회”라 한다)를 설치할 수 있다.\n1. 원자력발전산업의 건전한 기반조성을 위한 정부의 관리ㆍ감독체계의 점검과 개선에 관한 사항\n2. 원자력발전소 건설ㆍ운영 과정의 투명성과 건전성을 저해하는 요인의 해소에 필요한 관계 기관 간의 협력에 관한 사항\n3. 원자력발전소의 해외수출을 촉진하는 데 필요한 관계 기관 간의 협력에 관한 사항\n4. 그 밖에 원자력발전산업의 건전한 기반조성에 필요하다고 인정되는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제1항. 퇴직 후 밀접한 업무 관련 기관 취업 제한. -/
abbrev restriction (registrationRequired withinThreeYearsOfRetirement closelyRelated
    employmentAllowed : Prop) : Prop :=
  registrationRequired ∧ withinThreeYearsOfRetirement ∧ closelyRelated → ¬employmentAllowed

/-- 제29조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
원자력발전공공기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제18조제1항. 협력업체의 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제2항. 의무준수에 관한 조사 중 ‘매년’의 주기. -/
abbrev annual22p2 (years : Nat) : Prop :=
  years = 1

/-- 제30조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제30조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제30조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제30조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제31조제2항. 가중처벌 중 ‘5배 이상 10배 이하’. -/
abbrev bound31p2 (multiple : Nat) : Prop :=
  multiple ≥ 5 ∧ multiple ≤ 10

end KoreanLaw.NuclearOperators
