import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재일교포 북송저지 특수임무수행자 보상에 관한 법률 -/

namespace KoreanLaw.Repatriation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«특수임무» : LegalTerm .repatriation :=
  ⟨"특수임무", "제2조제1호", "\"특수임무\"란 1959년 3월부터 1961년 12월 사이에 당시 치안국 주관으로 일본에서 재일교포가 북한으로 송환되는 것을 막기 위하여 수행한 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«특수임무수행자» : LegalTerm .repatriation :=
  ⟨"특수임무수행자", "제2조제2호", "\"특수임무수행자\"란 특수임무를 수행하기 위하여 치안국 주관하에 훈련을 받은 후 일본으로 파견된 자로서 제3조제1항제1호에 따라 특수임무수행자로 인정된 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유족» : LegalTerm .repatriation :=
  ⟨"유족", "제2조제3호", "\"유족\"이란 특수임무수행자로서 사망하거나 사망한 것으로 인정된 자의 「민법」에 따른 재산상속인을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«특수임무수행자보상심의위원회» : Institution .repatriation :=
  ⟨"특수임무수행자보상심의위원회", "제3조제1항", .optional, "행정안전부장관은 특수임무수행자의 인정 및 보상 등에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 필요한 경우 특수임무수행자보상심의위원회(이하 \"위원회\"라 한다)를 구성ㆍ운영할 수 있다.\n1. 특수임무수행자 또는 유족에 해당하는지에 관한 사항\n2. 특수임무수행자 또는 유족에 대한 보상금 및 위로금의 지급에 관한 사항\n3. 특수임무수행자 관련 단체의 지원에 관한 사항\n4. 그 밖에 보상 등과 관련하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조. 지급결정서 정본 송달일부터 보상금등 소멸시효. -/
abbrev lapse (unexercisedAfterService extinguished : Prop) (years : Nat) : Prop :=
  unexercisedAfterService ∧ 3 ≤ years → extinguished

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 특수임무수행자보상심의위원회 중 ‘7명 이내’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제6조제2항. 보상금등의 지급신청 중 ‘1년 이내’. -/
abbrev bound6p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조. 지급결정 중 ‘5개월 이내’. -/
abbrev bound7 (months : Nat) : Prop :=
  months ≤ 5

/-- 제9조제1항. 재심의 중 ‘30일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제2항. 재심의 중 ‘3개월 이내’. -/
abbrev bound9p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제13조제2항. 결정전치주의 등 중 ‘60일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제14조제1항. 보상금등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제19조제1항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Repatriation
