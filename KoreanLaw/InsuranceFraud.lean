import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 보험사기방지 특별법 -/

namespace KoreanLaw.InsuranceFraud

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«보험사기행위» : LegalTerm .insuranceFraud :=
  ⟨"보험사기행위", "제2조제1호", "\"보험사기행위\"란 보험사고의 발생, 원인 또는 내용에 관하여 보험자를 기망하여 보험금을 청구하는 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보험회사» : LegalTerm .insuranceFraud :=
  ⟨"보험회사", "제2조제2호", "\"보험회사\"란 「보험업법」 제4조에 따른 허가를 받아 보험업을 경영하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조의3제3항. 자료제공의 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 보험사기죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 보험사기죄 중 ‘10년 이하’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제8조제1항. 보험사기죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount8p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제11조제1항. 보험사기죄의 가중처벌 중 ‘5억원 이상’(원 단위). -/
abbrev amount11p1 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제11조제1항제1호. 보험사기죄의 가중처벌 중 ‘5년 이상’. -/
abbrev bound11p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제11조제1항제1호. 보험사기죄의 가중처벌 중 ‘50억원 이상’(원 단위). -/
abbrev amount11p1i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제11조제1항제2호. 보험사기죄의 가중처벌 중 ‘3년 이상’. -/
abbrev bound11p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제11조제1항제2호. 보험사기죄의 가중처벌 중 ‘5억원 이상’(원 단위). -/
abbrev amount11p1i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제11조제1항제2호. 보험사기죄의 가중처벌 중 ‘50억원 미만’(원 단위). -/
abbrev amount11p1i2n2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제14조. 벌칙 중 ‘3년 이하’. -/
abbrev bound14 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount14 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제15조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount15p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.InsuranceFraud
