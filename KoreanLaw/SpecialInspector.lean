import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 특별감찰관법 -/

namespace KoreanLaw.SpecialInspector

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«비위행위» : LegalTerm .specialInspector :=
  ⟨"비위행위", "제2조", "이 법에서 사용하는 \"비위행위\"란 다음 각 호의 어느 하나에 해당하는 행위를 말한다.\n1. 실명(實名)이 아닌 명의로 계약을 하거나 알선ㆍ중개하는 등으로 개입하는 행위\n2. 공기업이나 공직 유관 단체와 수의계약하거나 알선ㆍ중개하는 등으로 개입하는 행위\n3. 인사 관련 등 부정한 청탁을 하는 행위\n4. 부당하게 금품ㆍ향응을 주고 받는 행위\n5. 공금을 횡령ㆍ유용하는 행위"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 제5조의 사람에 대한 비위 정보의 신빙성ㆍ구체성과 신분관계 발생 후 행위 요건. -/
abbrev inspectionTrigger (credible specificallyIdentified afterStatusBegan : Prop) : Prop :=
  credible ∧ specificallyIdentified ∧ afterStatusBegan

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 비위행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제3항. 감찰개시 중 ‘1개월 이내’. -/
abbrev bound6p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제6조제4항. 감찰개시 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 특별감찰관의 임명 중 ‘15년 이상’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제7조제2항. 특별감찰관의 임명 중 ‘3일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제8조제2항. 특별감찰관의 임기 중 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조. 특별감찰관보와 감찰담당관 중 ‘10명 이내’. -/
abbrev bound9 (people : Nat) : Prop :=
  people ≤ 10

/-- 제10조제1항. 공무원 파견요청 등 중 ‘20명 이내’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제13조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 해임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p3n2 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.SpecialInspector
