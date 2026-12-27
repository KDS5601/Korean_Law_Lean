import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 금융거래지표의 관리에 관한 법률 -/

namespace KoreanLaw.FinancialBenchmarks

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .financialBenchmarks :=
  ⟨"금융회사등", "제2조제1호", "“금융회사등”이란 「금융위원회의 설치 등에 관한 법률」 제38조 각 호의 기관 및 그 밖의 법률에 따라 금융거래 업무를 하는 기관으로서 대통령령으로 정하는 기관을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«금융거래지표» : LegalTerm .financialBenchmarks :=
  ⟨"금융거래지표", "제2조제2호", "“금융거래지표”란 금융회사등이 금융 계약의 당사자가 되거나 중개 또는 매매를 하는 금융거래에서 거래 상대방에게 지급하거나 교환하여야 할 금액이나 금융상품의 가치(대출ㆍ예금의 이자, 「자본시장과 금융투자업에 관한 법률」 제3조에 따른 금융투자상품의 이자ㆍ약정지급액ㆍ가격ㆍ가치 또는 같은 법 제9조제18항에 따른 집합투자기구의 성과보수 등을 말한다)를 결정할 때 준거가 되는 수치로서 다음 각 목의 요건을 모두 갖춘 것을 말한다.\n가. 시장에서 이루어진 거래에 기반한 수치, 호가(呼價), 평가액 또는 추정치 등의 자료(이하 “기초자료”라 한다)를 모아서 사전에 정해진 방식에 따라 산출하는 것일 것\n나. 일반인에게 실시간 또는 주기적으로 공개되는 것일 것"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«중요지표» : LegalTerm .financialBenchmarks :=
  ⟨"중요지표", "제2조제3호", "“중요지표”란 제4조제1항 각 호의 어느 하나에 해당하는 경우로서 금융위원회가 지정한 금융거래지표를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«산출업무» : LegalTerm .financialBenchmarks :=
  ⟨"산출업무", "제2조제4호", "“산출업무”란 금융거래지표를 산정하여 확정하고 이를 사용자에게 제공하는 업무 및 이에 딸린 업무를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«제출업무» : LegalTerm .financialBenchmarks :=
  ⟨"제출업무", "제2조제5호", "“제출업무”란 산출업무를 수행하는 기관에 기초자료를 제출하는 업무 및 이에 딸린 업무를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«중요지표산출기관» : LegalTerm .financialBenchmarks :=
  ⟨"중요지표산출기관", "제2조제6호", "“중요지표산출기관”이란 제5조제1항에 따라 금융위원회가 중요지표의 산출업무를 수행하도록 지정한 기관을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«중요지표 관리위원회» : Institution .financialBenchmarks :=
  ⟨"중요지표 관리위원회", "제6조제1항", .required, "중요지표산출기관 또는 제5조제2항제4호에 따라 산출업무규정을 제정하여 미리 금융위원회의 승인을 받으려는 기관은 다음 각 호의 사항을 심의하기 위하여 대통령령으로 정하는 바에 따라 중요지표 관리위원회를 두어야 한다.\n1. 산출업무규정의 제정 및 개정\n2. 기초자료의 수집, 중요지표의 산정ㆍ확정 및 제공과 관련된 중요 사항\n3. 그 밖에 중요지표의 신뢰성ㆍ타당성 확보를 위한 관리와 관련된 사항으로서 대통령령으로 정하는 중요 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 기초자료 제출이나 중요지표 산출 중 부정한 방법의 금지. -/
abbrev benchmarkIntegrity (submitting calculating distortion manipulation otherFraud : Prop) : Prop
    :=
  (submitting ∨ calculating) → ¬(distortion ∨ manipulation ∨ otherFraud)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 중요지표의 지정 및 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제2항. 중요지표산출기관의 지정 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제5조제3항. 중요지표산출기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제4항. 중요지표산출기관 등의 의무 등 중 ‘1회 이상’. -/
abbrev bound6p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제6조제5항. 중요지표산출기관 등의 의무 등 중 ‘1회 이상’. -/
abbrev bound6p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제6조제5항. 중요지표산출기관 등의 의무 등 중 ‘1회 이상’. -/
abbrev bound6p5n2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제6조제6항. 중요지표산출기관 등의 의무 등 중 ‘20일 이상’. -/
abbrev bound6p6 (days : Nat) : Prop :=
  days ≥ 20

/-- 제7조제1항. 중요지표 산출업무의 중단 중 ‘20일 이상’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≥ 20

/-- 제12조제2항제4호. 감독ㆍ검사 및 행정처분 중 ‘6개월 이내’. -/
abbrev bound12p2i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제2항제5호. 감독ㆍ검사 및 행정처분 중 ‘6개월 이내’. -/
abbrev bound12p2i5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제2항제6호. 감독ㆍ검사 및 행정처분 중 ‘6개월 이내’. -/
abbrev bound12p2i6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount13p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제14조제1항. 행정기관 등에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 외국 산출기관에 대한 특례 중 각 호의 결합(모두). -/
abbrev allItems15p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제18조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조제1항. 벌칙 중 ‘2배 이상 5배 이하’. -/
abbrev bound18p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제18조제1항. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제18조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제19조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제19조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제19조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제19조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 과태료 중 ‘3백만원 이하’(원 단위). -/
abbrev amount19p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FinancialBenchmarks
