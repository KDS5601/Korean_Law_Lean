import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건축물의 분양에 관한 법률 -/

namespace KoreanLaw.BuildingSales

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«건축물» : LegalTerm .buildingSales :=
  ⟨"건축물", "제2조제1호", "\"건축물\"이란 「건축법」 제2조제1항제2호의 건축물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«분양» : LegalTerm .buildingSales :=
  ⟨"분양", "제2조제2호", "\"분양\"이란 분양사업자가 건축하는 건축물의 전부 또는 일부를 2인 이상에게 판매하는 것을 말한다. 다만, 「건축법」 제2조제2항에 따른 건축물의 용도 중 둘 이상의 용도로 사용하기 위하여 건축하는 건축물을 판매하는 경우 어느 하나의 용도에 해당하는 부분의 바닥면적이 제3조제1항제1호에서 정한 규모 이상에 해당하고 그 부분의 전부를 1인에게 판매하는 것은 제외한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«분양사업자» : LegalTerm .buildingSales :=
  ⟨"분양사업자", "제2조제3호", "\"분양사업자\"란 「건축법」 제2조제1항제12호의 건축주로서 건축물을 분양하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«분양받은 자» : LegalTerm .buildingSales :=
  ⟨"분양받은 자", "제2조제4호", "\"분양받은 자\"란 제6조제3항부터 제5항까지의 규정에 따라 분양사업자와 건축물의 분양계약을 체결한 자를 말한다."⟩

/-- 제4조제3항. 정의 선언. -/
def «정의».«분양보증» : LegalTerm .buildingSales :=
  ⟨"분양보증", "제4조제3항", "제1항제1호에서 \"분양보증\"이란 분양사업자가 파산 등의 사유로 분양계약을 이행할 수 없게 되는 경우 해당 건축물의 분양(사용승인을 포함한다)의 이행이나 납부한 분양대금의 환급(분양받은 자가 원하는 경우로 한정한다)을 책임지는 보증을 말한다."⟩

/-- 제4조제5항. 정의 선언. -/
def «정의».«다른 건설업자» : LegalTerm .buildingSales :=
  ⟨"다른 건설업자", "제4조제5항", "제1항제2호에서 \"다른 건설업자\"란 「건설산업기본법」 제2조제7호에 따른 건설사업자로서 대통령령으로 정하는 건설업자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2호. ‘분양’의 정의 중 ‘2인 이상’. -/
abbrev bound2i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제3조제1항. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제2항. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조제1항제2호. 분양 시기 등 중 ‘3분의 2 이상’. -/
abbrev ratio4p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제6조의3제2항. 분양 건축물의 전매행위 제한 중 ‘2명 이상’. -/
abbrev bound6s3p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조의3제3항. 분양 건축물의 전매행위 제한 중 ‘2인 이상’. -/
abbrev bound6s3p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조의4. 분양 건축물의 계약 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 설계의 변경 중 ‘5분의 4 이상’. -/
abbrev ratio7p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제7조제1항. 설계의 변경 중 ‘3분의 2 이상’. -/
abbrev ratio7p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제2항. 시정명령 중 ‘10일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제9조의2제2항. 보고 및 감독 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제1항. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount10p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제10조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount10p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제11조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare11 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제12조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount12p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제12조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount12p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.BuildingSales
