import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 특수임무수행자 보상에 관한 법률 -/

namespace KoreanLaw.SpecialMissionCompensation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«특수임무» : LegalTerm .specialMissionCompensation :=
  ⟨"특수임무", "제2조제1항제1호", "“특수임무”라 함은 특별한 내용ㆍ형태의 정보수집 등을 목적으로 하는 국가를 위한 특별한 희생이 요구되는 활동을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«특수임무수행자» : LegalTerm .specialMissionCompensation :=
  ⟨"특수임무수행자", "제2조제1항제2호", "“특수임무수행자”라 함은 1948년 8월 15일부터 2002년 12월 31일 사이에 대통령령이 정하는 기간중 군 첩보부대에 소속되어 특수임무를 하였거나 이와 관련한 교육훈련을 받은 자로서 제4조제2항제1호에 의하여 특수임무수행자로 인정된 자를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«유족» : LegalTerm .specialMissionCompensation :=
  ⟨"유족", "제2조제1항제3호", "“유족”이라 함은 특수임무수행자의 민법상 재산상속인을 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«특수임무수행자보상심의위원회» : Institution .specialMissionCompensation :=
  ⟨"특수임무수행자보상심의위원회", "제4조제1항", .required, "특수임무수행자 및 그 유족에 대한 보상 등에 관한 사항을 심의ㆍ의결하기 위하여 국방부장관 소속으로 특수임무수행자보상심의위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제1항. 보상금등 결정서 정본 송달. -/
abbrev service (paymentDecided nonpaymentDecided originalServedOnApplicant : Prop) (days : Nat) :
    Prop :=
  paymentDecided ∨ nonpaymentDecided → originalServedOnApplicant ∧ days ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2제1항. 이 법 적용대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem2s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조제3항. 특수임무수행자보상심의위원회 중 ‘15인 이내’. -/
abbrev bound4p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제12조제1항. 결정서의 송달 중 ‘30일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제1항. 재심 중 ‘30일 이내’. -/
abbrev bound13p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제2항. 결정전치주의 등 중 ‘60일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제23조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제23조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제23조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound23p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound23p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제23조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제23조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound23p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount23p3 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.SpecialMissionCompensation
