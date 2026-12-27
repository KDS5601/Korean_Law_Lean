import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 금융복합기업집단의 감독에 관한 법률 -/

namespace KoreanLaw.FinancialGroups

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융회사» : LegalTerm .financialGroups :=
  ⟨"금융회사", "제2조제1호", "“금융회사”란 다음 각 목의 어느 하나에 해당하는 회사(외국 법인을 포함한다)를 말한다.\n가. 대통령령으로 정하는 금융업을 영위하는 회사\n나. 금융업의 영위와 밀접한 관련이 있는 사업의 영위를 목적으로 하는 회사로서 대통령령으로 정하는 회사"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기업집단» : LegalTerm .financialGroups :=
  ⟨"기업집단", "제2조제2호", "“기업집단”이란 「독점규제 및 공정거래에 관한 법률」 제2조제2호에 따른 기업집단을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«금융복합기업집단» : LegalTerm .financialGroups :=
  ⟨"금융복합기업집단", "제2조제3호", "“금융복합기업집단”이란 동일한 기업집단에 속한 둘 이상의 금융회사로 구성된 집단으로서 제5조제1항에 따라 지정된 집단을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소속금융회사» : LegalTerm .financialGroups :=
  ⟨"소속금융회사", "제2조제4호", "“소속금융회사”란 금융복합기업집단에 속하는 금융회사를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«대주주» : LegalTerm .financialGroups :=
  ⟨"대주주", "제2조제5호", "“대주주”란 「금융회사의 지배구조에 관한 법률」 제2조제6호에 따른 대주주를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«위험집중» : LegalTerm .financialGroups :=
  ⟨"위험집중", "제2조제6호", "“위험집중”이란 금융복합기업집단의 거래 상대방이나 거래분야 등이 특정 대상이나 특정 분야 등에 편중되어 있어 해당 금융복합기업집단의 지급 여력 또는 재무 상황을 위태롭게 할 수 있는 상태를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«내부거래» : LegalTerm .financialGroups :=
  ⟨"내부거래", "제2조제7호", "“내부거래”란 금융회사가 대주주(그와 대통령령으로 정하는 특수한 관계에 있는 자를 포함한다. 이하 같다)를 상대방으로 하거나 대주주를 위하여 하는 거래로서 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 가지급금 또는 대여금 등의 자금을 제공 또는 거래하는 행위\n나. 주식 또는 회사채 등의 유가증권을 제공 또는 거래하는 행위\n다. 부동산 또는 무체재산권 등의 자산을 제공 또는 거래하는 행위\n라. 상품 또는 용역을 제공 또는 거래하는 행위"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«금융관계법령» : LegalTerm .financialGroups :=
  ⟨"금융관계법령", "제2조제8호", "“금융관계법령”이란 대통령령으로 정하는 금융 관계 법령 및 이에 상당하는 외국의 금융 관계 법령을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조제2항. 이의신청 결정의 기본 60일과 부득이한 사정으로 결정이 불가능할 때의 연장 상한. -/
abbrev decision (days extensionDays : Nat) (unavoidable : Prop) : Prop :=
  days ≤ 60 + extensionDays ∧ extensionDays ≤ 30 ∧ (extensionDays > 0 → unavoidable)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제1항. 금융복합기업집단의 지정 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조제2항. 대표금융회사의 선정 중 ‘1개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제15조제2항. 금융복합기업집단의 내부거래 및 위험집중 관리 중 ‘3분의 2 이상’. -/
abbrev ratio15p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제22조제1항. 경영개선계획의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound27p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound27p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제28조. 인허가 등의 심사 시 고려사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제2항. 고객정보의 제공ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제6항. 고객정보의 제공ㆍ관리 중 ‘1명 이상’. -/
abbrev bound29p6 (people : Nat) : Prop :=
  people ≥ 1

/-- 제32조. 벌칙 중 ‘10년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 10

/-- 제32조. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제33조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare33 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제34조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제34조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 100000000

end KoreanLaw.FinancialGroups
