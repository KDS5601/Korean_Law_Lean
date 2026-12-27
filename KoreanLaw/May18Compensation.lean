import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 5ㆍ18민주화운동 관련자 보상 등에 관한 법률 -/

namespace KoreanLaw.May18Compensation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«5ㆍ18민주화운동» : LegalTerm .may18Compensation :=
  ⟨"5ㆍ18민주화운동", "제2조제1호", "“5ㆍ18민주화운동”이란 1979년 12월 12일과 1980년 5월 18일을 전후하여 발생한 헌정질서 파괴범죄와 반인도적 범죄에 대항하여 시민들이 전개한 민주화운동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«관련자» : LegalTerm .may18Compensation :=
  ⟨"관련자", "제2조제2호", "“관련자”란 다음 각 목의 어느 하나에 해당하는 사람 중 제4조에 따른 5ㆍ18민주화운동관련자보상심의위원회에서 심의ㆍ결정된 사람을 말한다.\n가. 5ㆍ18민주화운동과 관련하여 사망하거나 행방불명된 사람\n나. 5ㆍ18민주화운동과 관련하여 상이(傷痍)를 입은 사람\n다. 5ㆍ18민주화운동과 관련하여 대통령령으로 정하는 질병을 앓거나 그 후유증으로 사망한 것으로 인정되는 사람\n라. 5ㆍ18민주화운동과 관련하여 성폭력 피해를 입은 사람\n마. 5ㆍ18민주화운동과 관련하여 수배ㆍ연행 또는 구금된 사람\n바. 5ㆍ18민주화운동과 관련하여 공소기각ㆍ유죄판결ㆍ면소판결ㆍ해직 또는 학사징계를 받은 사람"⟩

/-- 제2조의2제1항. 정의 선언. -/
def «정의».«유족» : LegalTerm .may18Compensation :=
  ⟨"유족", "제2조의2제1항", "이 법에서 “유족”이란 관련자의 「민법」에 따른 재산상속인을 말한다. 다만, 행방불명된 사람의 경우에는 그가 행방불명된 당시 「민법」에 따라 재산상속인이 될 사람을 유족으로 본다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«5ㆍ18민주화운동관련자보상지원위원회» : Institution .may18Compensation :=
  ⟨"5ㆍ18민주화운동관련자보상지원위원회", "제3조제1항", .required, "이 법에 따른 관련자와 그 유족에 대한 보상 등을 지원하기 위하여 국무총리 소속으로 5ㆍ18민주화운동관련자보상지원위원회(이하 “보상지원위원회”라 한다)를 둔다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«5ㆍ18민주화운동관련자보상심의위원회» : Institution .may18Compensation :=
  ⟨"5ㆍ18민주화운동관련자보상심의위원회", "제4조제1항", .required, "이 법에 따른 관련자와 그 유족에 대한 사실 심사와 그 밖의 보상 등의 심의ㆍ결정을 위하여 전남광주통합특별시에 5ㆍ18민주화운동관련자보상심의위원회(이하 “보상심의위원회”라 한다)를 둔다."⟩

/-- 제4조제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .may18Compensation :=
  ⟨"분과위원회", "제4조제4항", .optional, "보상심의위원회는 제2항제1호의 심사와 같은 항 제2호의 판정을 위하여 각각 10명 이내의 위원으로 구성된 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조. 보상심의위원회 지급 여부·금액 결정의 일반 기한과 행방불명 특례. -/
abbrev decision (missing decidedAndAssessed : Prop) (daysFromClaim : Nat) : Prop :=
  (¬missing → decidedAndAssessed ∧ daysFromClaim ≤ 90) ∧ (missing → decidedAndAssessed ∧
    daysFromClaim ≤ 120)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 5ㆍ18민주화운동관련자보상지원위원회 중 ‘15명 이내’. -/
abbrev bound3p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제4조제3항. 5ㆍ18민주화운동관련자보상심의위원회 중 ‘15명 이내’. -/
abbrev bound4p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제4조제4항. 5ㆍ18민주화운동관련자보상심의위원회 중 ‘10명 이내’. -/
abbrev bound4p4 (people : Nat) : Prop :=
  people ≤ 10

/-- 제9조. 심의와 결정 중 ‘90일 이내’. -/
abbrev bound9 (days : Nat) : Prop :=
  days ≤ 90

/-- 제9조. 심의와 결정 중 ‘120일 이내’. -/
abbrev bound9n2 (days : Nat) : Prop :=
  days ≤ 120

/-- 제10조제1항. 결정서 송달 중 ‘30일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제1항. 재심의 중 ‘30일 이내’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제2항. [결정전치주의(決定前置主義)] 중 ‘60일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제17조제1항. 보상금등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 형사보상청구 기간에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제1항. 형사보상청구 기간에 관한 특례 중 ‘1년 이내’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제2항. 형사보상청구 기간에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 형사보상청구 기간에 관한 특례 중 ‘1년 이내’. -/
abbrev bound23p2 (years : Nat) : Prop :=
  years ≤ 1

end KoreanLaw.May18Compensation
