import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부동산 실권리자명의 등기에 관한 법률 -/

namespace KoreanLaw.RealEstateNames

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«명의신탁약정» : LegalTerm .realEstateNames :=
  ⟨"명의신탁약정", "제2조제1호", "\"명의신탁약정\"(名義信託約定)이란 부동산에 관한 소유권이나 그 밖의 물권(이하 \"부동산에 관한 물권\"이라 한다)을 보유한 자 또는 사실상 취득하거나 취득하려고 하는 자[이하 \"실권리자\"(實權利者)라 한다]가 타인과의 사이에서 대내적으로는 실권리자가 부동산에 관한 물권을 보유하거나 보유하기로 하고 그에 관한 등기(가등기를 포함한다. 이하 같다)는 그 타인의 명의로 하기로 하는 약정[위임ㆍ위탁매매의 형식에 의하거나 추인(追認)에 의한 경우를 포함한다]을 말한다. 다만, 다음 각 목의 경우는 제외한다.\n가. 채무의 변제를 담보하기 위하여 채권자가 부동산에 관한 물권을 이전(移轉)받거나 가등기하는 경우\n나. 부동산의 위치와 면적을 특정하여 2인 이상이 구분소유하기로 하는 약정을 하고 그 구분소유자의 공유로 등기하는 경우\n다. 「신탁법」 또는 「자본시장과 금융투자업에 관한 법률」에 따른 신탁재산인 사실을 등기한 경우"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«명의신탁자» : LegalTerm .realEstateNames :=
  ⟨"명의신탁자", "제2조제2호", "\"명의신탁자\"(名義信託者)란 명의신탁약정에 따라 자신의 부동산에 관한 물권을 타인의 명의로 등기하게 하는 실권리자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«명의수탁자» : LegalTerm .realEstateNames :=
  ⟨"명의수탁자", "제2조제3호", "\"명의수탁자\"(名義受託者)란 명의신탁약정에 따라 실권리자의 부동산에 관한 물권을 자신의 명의로 등기하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«실명등기» : LegalTerm .realEstateNames :=
  ⟨"실명등기", "제2조제4호", "\"실명등기\"(實名登記)란 법률 제4944호 부동산실권리자명의등기에관한법률 시행 전에 명의신탁약정에 따라 명의수탁자의 명의로 등기된 부동산에 관한 물권을 법률 제4944호 부동산실권리자명의등기에관한법률 시행일 이후 명의신탁자의 명의로 등기하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의2제1항. 과징금 납부기한의 연장 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조의2제2항. 과징금 납부기한의 연장 및 분할 납부 중 ‘30일 이내’. -/
abbrev bound5s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조의2제3항. 과징금 납부기한의 연장 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제7조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount7p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제7조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound7p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount7p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제8조. 종중, 배우자 및 종교단체에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 장기미등기자에 대한 벌칙 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 장기미등기자에 대한 벌칙 등 중 ‘3년 이내’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제5항. 장기미등기자에 대한 벌칙 등 중 ‘5년 이하’. -/
abbrev bound10p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제10조제5항. 장기미등기자에 대한 벌칙 등 중 ‘2억원 이하’(원 단위). -/
abbrev amount10p5 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제11조제2항. 기존 명의신탁약정에 따른 등기의 실명등기 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 기존 명의신탁약정에 따른 등기의 실명등기 등 중 ‘1년 이내’. -/
abbrev bound11p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조제4항. 기존 명의신탁약정에 따른 등기의 실명등기 등 중 ‘1년 이내’. -/
abbrev bound11p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조제3항. 실명등기의무 위반의 효력 등 중 ‘5년 이하’. -/
abbrev bound12p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제12조제3항. 실명등기의무 위반의 효력 등 중 ‘2억원 이하’(원 단위). -/
abbrev amount12p3 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제12조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare12s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제13조제1항. 실명등기에 대한 조세부과의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 실명등기에 대한 조세부과의 특례 중 ‘5천만원 이하’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제14조제1항. 기존 양도담보권자의 서면 제출 의무 등 중 ‘1년 이내’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 1

end KoreanLaw.RealEstateNames
