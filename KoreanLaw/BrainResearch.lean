import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 뇌연구 촉진법 -/

namespace KoreanLaw.BrainResearch

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«뇌연구» : LegalTerm .brainResearch :=
  ⟨"뇌연구", "제2조제1호", "“뇌연구”란 뇌과학(腦科學), 뇌의약학(腦醫藥學), 뇌공학(腦工學), 뇌융합기술 및 이와 관련된 모든 분야에 대한 연구를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«뇌과학» : LegalTerm .brainResearch :=
  ⟨"뇌과학", "제2조제2호", "“뇌과학”이란 뇌의 신경생물학적 구조, 인지(認知), 사고, 언어심리 및 행동 등의 고등신경(高等神經) 정신활동에 대한 포괄적인 이해를 위한 기초학문을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«뇌의약학» : LegalTerm .brainResearch :=
  ⟨"뇌의약학", "제2조제3호", "“뇌의약학”이란 뇌의 구조 및 기능상의 결함과 뇌의 노화 등으로 인한 신체적ㆍ정신적 질환 및 장애의 원인 규명과 이의 치료, 예방 등에 관한 학문을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«뇌공학» : LegalTerm .brainResearch :=
  ⟨"뇌공학", "제2조제4호", "“뇌공학”이란 뇌의 고도의 지적 정보처리 구조와 기능을 이해하고 이의 공학적 응용을 위한 이론 및 기술에 관한 학문을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«뇌연구자원» : LegalTerm .brainResearch :=
  ⟨"뇌연구자원", "제2조제4호의2", "“뇌연구자원”이란 뇌와 관련된 조직ㆍ세포ㆍ체액 등과 그로부터 분리한 산물, 임상정보 및 역학정보 등을 말한다."⟩

/-- 제2조제4호의3. 정의 선언. -/
def «정의».«뇌은행» : LegalTerm .brainResearch :=
  ⟨"뇌은행", "제2조제4호의3", "“뇌은행”이란 뇌연구자원의 확보ㆍ보존ㆍ관리 및 활용 업무를 수행하는 기관으로서 제15조의2제1항에 따라 지정받은 기관을 말한다."⟩

/-- 제2조제4호의4. 정의 선언. -/
def «정의».«뇌융합기술» : LegalTerm .brainResearch :=
  ⟨"뇌융합기술", "제2조제4호의4", "“뇌융합기술”이란 정보통신기술 또는 나노기술 등 다른 연구분야 기술을 뇌과학, 뇌의약학, 뇌공학 등에 융합하거나 복합한 기술로서 뇌질환의 진단, 뇌신경의 물리적ㆍ시각적ㆍ감각적 자극을 통한 뇌질환의 치료ㆍ예방, 뇌기능 활성화ㆍ활용 등에 적용되는 기술을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«관계 중앙행정기관» : LegalTerm .brainResearch :=
  ⟨"관계 중앙행정기관", "제2조제5호", "“관계 중앙행정기관”이란 과학기술정보통신부, 교육부, 산업통상부, 보건복지부 및 질병관리청을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«뇌산업» : LegalTerm .brainResearch :=
  ⟨"뇌산업", "제2조제6호", "“뇌산업”이란 뇌연구에 따른 기술이 적용된 제품을 개발ㆍ생산 또는 유통하거나 이와 관련된 서비스를 제공하는 산업을 말한다."⟩

/-- 제6조의2제1항. 설치 선언. -/
def «설치».«뇌연구실무추진위원회» : Institution .brainResearch :=
  ⟨"뇌연구실무추진위원회", "제6조의2제1항", .optional, "심의회에 상정할 안건을 사전에 심의하기 위하여 과학기술정보통신부장관 소속으로 뇌연구실무추진위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조의4제4항. 제1항제1호 또는 제4호로 취소된 뇌은행의 취소일부터 2년 이내 재지정 금지. -/
abbrev redesignation (itemOne itemFour withinTwoYears redesignated : Prop) : Prop :=
  (itemOne ∨ itemFour) ∧ withinTwoYears → ¬redesignated

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용 범위 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application3 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제5조제3항. 뇌연구촉진기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제1항. 뇌연구촉진시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 뇌연구 투자의 확대 중 ‘매년’의 주기. -/
abbrev annual9p2 (years : Nat) : Prop :=
  years = 1

/-- 제15조의3제3항. 뇌은행의 업무 등 중 ‘매년’의 주기. -/
abbrev annual15s3p3 (years : Nat) : Prop :=
  years = 1

/-- 제15조의4제1항. 뇌은행의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조의4제1항. 뇌은행의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound15s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조의4제4항. 뇌은행의 지정 취소 등 중 ‘2년 이내’. -/
abbrev bound15s4p4 (years : Nat) : Prop :=
  years ≤ 2

end KoreanLaw.BrainResearch
