import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 채권의 공정한 추심에 관한 법률 -/

namespace KoreanLaw.DebtCollection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«채권추심자» : LegalTerm .debtCollection :=
  ⟨"채권추심자", "제2조제1호", "\"채권추심자\"란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「대부업 등의 등록 및 금융이용자 보호에 관한 법률」에 따른 대부업자, 대부중개업자, 불법사금융업자, 불법사금융중개업자, 여신금융기관 및 이들로부터 대부계약에 따른 채권을 양도받거나 재양도 받은 자\n나. 가목에 규정된 자 외의 금전대여 채권자 및 그로부터 채권을 양도받거나 재양도 받은 자\n다. 「상법」에 따른 상행위로 생긴 금전채권을 양도받거나 재양도 받은 자\n라. 금전이나 그 밖의 경제적 이익을 대가로 받거나 받기로 약속하고 타인의 채권을 추심하는 자(채권추심을 목적으로 채권의 양수를 가장한 자를 포함한다)\n마. 가목부터 라목까지에 규정된 자들을 위하여 고용, 도급, 위임 등 원인을 불문하고 채권추심을 하는 자"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«채무자» : LegalTerm .debtCollection :=
  ⟨"채무자", "제2조제2호", "\"채무자\"란 채무를 변제할 의무가 있거나 채권추심자로부터 채무를 변제할 의무가 있는 것으로 주장되는 자연인(보증인을 포함한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관계인» : LegalTerm .debtCollection :=
  ⟨"관계인", "제2조제3호", "\"관계인\"이란 채무자와 동거하거나 생계를 같이 하는 자, 채무자의 친족, 채무자가 근무하는 장소에 함께 근무하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«채권추심» : LegalTerm .debtCollection :=
  ⟨"채권추심", "제2조제4호", "\"채권추심\"이란 채무자에 대한 소재파악 및 재산조사, 채권에 대한 변제 요구, 채무자로부터 변제 수령 등 채권의 만족을 얻기 위한 일체의 행위를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«개인정보» : LegalTerm .debtCollection :=
  ⟨"개인정보", "제2조제5호", "\"개인정보\"란 「개인정보 보호법」 제2조제1호의 개인정보를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«신용정보» : LegalTerm .debtCollection :=
  ⟨"신용정보", "제2조제6호", "\"신용정보\"란 「신용정보의 이용 및 보호에 관한 법률」 제2조제1호의 신용정보를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조. 동일 채권의 동시 추심 위임 인원 제한. -/
abbrev delegation (simultaneousAgents : Nat) : Prop :=
  simultaneousAgents < 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 채무확인서의 교부 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조. 동일 채권에 관한 복수 채권추심 위임 금지 중 ‘2인 이상’. -/
abbrev bound7 (people : Nat) : Prop :=
  people ≥ 2

/-- 제8조. 채무불이행정보 등록 금지 중 ‘30일 이내’. -/
abbrev bound8 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조. 폭행ㆍ협박 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조. 거짓 표시의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조. 불공정한 행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제15조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount15p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제15조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제15조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound15p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount15p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제16조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare16 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제17조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제17조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제17조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제17조제2항제2호. 과태료 중 ‘2인 이상’. -/
abbrev bound17p2i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제17조제2항제3호. 과태료 중 ‘30일 이내’. -/
abbrev bound17p2i3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount17p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DebtCollection
