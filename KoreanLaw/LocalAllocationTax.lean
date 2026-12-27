import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방교부세법 -/

namespace KoreanLaw.LocalAllocationTax

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지방교부세» : LegalTerm .localAllocationTax :=
  ⟨"지방교부세", "제2조제1호", "\"지방교부세\"란 제4조에 따라 산정한 금액으로서 제6조, 제9조, 제9조의3 및 제9조의4에 따라 국가가 재정적 결함이 있는 지방자치단체에 교부하는 금액을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지방자치단체» : LegalTerm .localAllocationTax :=
  ⟨"지방자치단체", "제2조제2호", "\"지방자치단체\"란 「지방자치법」 제2조제1항 및 제2항에 따른 특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도 및 시ㆍ군ㆍ자치구와 같은 법 제176조제1항에 따른 지방자치단체조합을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기준재정수요액» : LegalTerm .localAllocationTax :=
  ⟨"기준재정수요액", "제2조제3호", "\"기준재정수요액\"이란 각 지방자치단체의 재정수요를 합리적으로 측정하기 위하여 제7조에 따라 산정한 금액을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기준재정수입액» : LegalTerm .localAllocationTax :=
  ⟨"기준재정수입액", "제2조제4호", "\"기준재정수입액\"이란 각 지방자치단체의 재정수입을 합리적으로 측정하기 위하여 제8조에 따라 산정한 금액을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«측정항목» : LegalTerm .localAllocationTax :=
  ⟨"측정항목", "제2조제5호", "\"측정항목\"이란 각 지방자치단체의 기준재정수요액을 합리적으로 측정하기 위하여 기능별ㆍ성질별로 분류하여 설정한 표준적 경비의 종류를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«측정단위» : LegalTerm .localAllocationTax :=
  ⟨"측정단위", "제2조제6호", "\"측정단위\"란 기준재정수요액을 합리적으로 측정하기 위한 각 측정항목의 단위를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«단위비용» : LegalTerm .localAllocationTax :=
  ⟨"단위비용", "제2조제7호", "\"단위비용\"이란 기준재정수요액을 산정하기 위한 각 측정단위의 단위당 금액을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조. 연간 네 차례의 교부와 특별교부세 예외 선택. -/
abbrev installments (special exceptionUsed : Prop) (periods : Nat) : Prop :=
  (exceptionUsed → special) ∧ (¬exceptionUsed → periods = 4)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제3항. 기준재정수요액 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의4제1항제1호. 소방안전교부세의 교부 중 ‘100분의 40 이상’. -/
abbrev ratio9s4p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제9조의4제1항제2호. 소방안전교부세의 교부 중 ‘100분의 5 이하’. -/
abbrev ratio9s4p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제13조제1항. 교부세액 등에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound13p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제2항. 교부세액 등에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조. 보통교부세의 보고 중 ‘3개월 이내’. -/
abbrev bound15 (months : Nat) : Prop :=
  months ≤ 3

end KoreanLaw.LocalAllocationTax
