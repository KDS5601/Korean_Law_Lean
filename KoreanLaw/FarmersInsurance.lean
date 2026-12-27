import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어업인의 안전보험 및 안전재해예방에 관한 법률 -/

namespace KoreanLaw.FarmersInsurance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농어업작업» : LegalTerm .farmersInsurance :=
  ⟨"농어업작업", "제2조제1호", "“농어업작업”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호의 농업과 「수산업ㆍ어촌 발전 기본법」 제3조제1호가목의 어업 및 같은 호 마목의 양식업을 목적으로 이루어지는 모든 형태의 작업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농어업인» : LegalTerm .farmersInsurance :=
  ⟨"농어업인", "제2조제2호", "“농어업인”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인과 「수산업ㆍ어촌 발전 기본법」 제3조제3호에 따른 어업인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농어업근로자» : LegalTerm .farmersInsurance :=
  ⟨"농어업근로자", "제2조제3호", "“농어업근로자”란 농어업작업을 수행하기 위하여 농어업인이나 「농어업경영체 육성 및 지원에 관한 법률」 제2조제2호 및 제5호에 따른 농업법인 또는 어업법인에 고용되어 근로를 제공하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«농어업작업안전재해» : LegalTerm .farmersInsurance :=
  ⟨"농어업작업안전재해", "제2조제4호", "“농어업작업안전재해”란 농어업작업으로 인하여 발생한 농어업인 및 농어업근로자의 부상ㆍ질병ㆍ장해 또는 사망을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농어업인안전보험» : LegalTerm .farmersInsurance :=
  ⟨"농어업인안전보험", "제2조제5호", "“농어업인안전보험”이란 농어업인 또는 농어업근로자에게 발생한 농어업작업안전재해를 보상하기 위한 보험으로서 제7조제2항에 따라 농림축산식품부장관 또는 해양수산부장관과 약정을 체결한 보험사업자가 농어업인 또는 농업법인ㆍ어업법인에 대하여 판매하는 보험을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«보험료» : LegalTerm .farmersInsurance :=
  ⟨"보험료", "제2조제6호", "“보험료”란 농어업인안전보험에 관한 보험계약자와 보험사업자 간의 약정에 따라 보험계약자가 보험사업자에게 지급하여야 하는 금액을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«보험금» : LegalTerm .farmersInsurance :=
  ⟨"보험금", "제2조제7호", "“보험금”이란 농어업인안전보험의 피보험자에게 농어업작업안전재해가 발생한 경우 보험계약자와 보험사업자 간의 약정에 따라 보험사업자가 피보험자 또는 그 유족 등에게 지급하는 금액을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«치유» : LegalTerm .farmersInsurance :=
  ⟨"치유", "제2조제8호", "“치유”란 부상 또는 질병이 완치되거나 치료 효과를 더 이상 기대할 수 없고 그 증상이 고정된 상태에 이르게 된 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«장해» : LegalTerm .farmersInsurance :=
  ⟨"장해", "제2조제9호", "“장해”란 부상 또는 질병이 치유되었으나 육체적 또는 정신적 훼손으로 인하여 노동능력이 상실되거나 감소된 상태를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 해당 연도 예산 범위에서 국가가 지원하는 계약자 부담 보험료의 최소 비율. 지방비는 제외한다. -/
abbrev stateShare (premium subsidy : Nat) : Prop :=
  0 < premium ∧ 2 * subsidy ≥ premium

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 국가 등의 재정지원 중 ‘100분의 50 이상’. -/
abbrev ratio4p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제6조제1항제3호. 피보험자 중 ‘2년 이내’. -/
abbrev bound6p1i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제8조제2항. 농어업작업안전재해의 인정기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제9항. 보험금의 종류 중 ‘1개월 이상’. -/
abbrev bound9p9 (months : Nat) : Prop :=
  months ≥ 1

/-- 제15조제2항. 통계의 수집ㆍ관리 및 실태조사 등 중 ‘2년마다’. -/
abbrev cycle15p2 (years : Nat) : Prop :=
  years = 2

/-- 제16조제1항. 농어업작업안전재해의 예방을 위한 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle16p1 (years : Nat) : Prop :=
  years = 5

/-- 제16조제2항. 농어업작업안전재해의 예방을 위한 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems16p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제16조제3항. 농어업작업안전재해의 예방을 위한 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual16p3 (years : Nat) : Prop :=
  years = 1

/-- 제16조제4항. 농어업작업안전재해의 예방을 위한 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual16p4 (years : Nat) : Prop :=
  years = 1

/-- 제23조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제23조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound23p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제23조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound23p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제4항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount23p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제24조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare24 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제25조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제25조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount25p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.FarmersInsurance
