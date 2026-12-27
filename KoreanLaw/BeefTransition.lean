import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 탄소중립에 따른 한우산업 전환 및 지원에 관한 법률 -/

namespace KoreanLaw.BeefTransition

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«한우» : LegalTerm .beefTransition :=
  ⟨"한우", "제2조제1호", "“한우”란 우리나라 고유의 유전특성과 순수혈통을 유지하며 사육되어 외래종과 분명히 구분되는 특징을 지니는 것으로 대통령령으로 정하는 바에 따라 인정된 품종의 소를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«한우농가» : LegalTerm .beefTransition :=
  ⟨"한우농가", "제2조제2호", "“한우농가”란 규모에 상관없이 한우를 생산 또는 사육하는 농가를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«한우산업» : LegalTerm .beefTransition :=
  ⟨"한우산업", "제2조제3호", "“한우산업”이란 한우의 생산ㆍ사육ㆍ가공ㆍ포장ㆍ보관ㆍ수송ㆍ유통ㆍ판매ㆍ수출 등에 관한 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«한우산업발전협의회» : Institution .beefTransition :=
  ⟨"한우산업발전협의회", "제10조제1항", .required, "한우산업 발전에 관한 다음 각 호의 사항을 심의하기 위하여 농림축산식품부장관 소속으로 한우산업발전협의회(이하 “협의회”라 한다)를 둔다.\n1. 한우수급과 관련된 중장기적 정책\n2. 수급상황과 환경을 고려한 적정 사육두수 규모 관리\n3. 제16조제1항에 따른 송아지생산안정자금 지급의 기준가격\n4. 우수한 한우 유전자 보호를 위한 관리 및 지원\n5. 환경변화에 따른 한우 생산 기술개발 및 보급\n6. 자원 재순환을 통한 사료자원 보급\n7. 한우의 유통 및 수출 지원\n8. 그 밖에 대통령령으로 정하는 사항"⟩

/-- 제10조제3항. 설치 선언. -/
def «설치».«분과위원회» : Institution .beefTransition :=
  ⟨"분과위원회", "제10조제3항", .optional, "협의회는 업무를 효율적으로 추진하기 위하여 한우수급조절협의회, 한우수출지원협의회 등 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 종합계획 및 시행계획의 수립ㆍ시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제33조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제32조제2항에 따라 농림축산식품부장관으로부터 위탁받은 업무에 종사하는 생산자단체, 한우 관련 기관 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 종합계획 및 시행계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 종합계획 및 시행계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제7항. 종합계획 및 시행계획의 수립ㆍ시행 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 시ㆍ도별계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 시ㆍ도별계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제3항. 시ㆍ도별계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 실태조사 및 통계작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제2항. 한우산업발전협의회 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제2항. 한우산업발전협의회 중 ‘21명 이내’. -/
abbrev bound10p2 (people : Nat) : Prop :=
  people ≤ 21

/-- 제12조제2항. 한우의 수급조절 중 ‘5년마다’. -/
abbrev cycle12p2 (years : Nat) : Prop :=
  years = 5

/-- 제15조제3항. 경영개선자금 지원 중 ‘3개월 이내’. -/
abbrev bound15p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제16조제6항. 송아지생산안정사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 한우의 날 중 ‘매년’의 주기. -/
abbrev annual31p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.BeefTransition
