import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 마약류 불법거래 방지에 관한 특례법 -/

namespace KoreanLaw.NarcoticsTrafficking

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«마약류» : LegalTerm .narcoticsTrafficking :=
  ⟨"마약류", "제2조제1항", "이 법에서 \"마약류\"란 「마약류 관리에 관한 법률」 제2조제2호에 따른 마약, 같은 조 제3호에 따른 향정신성의약품 및 같은 조 제4호에 따른 대마를 말한다."⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«마약류범죄» : LegalTerm .narcoticsTrafficking :=
  ⟨"마약류범죄", "제2조제2항", "이 법에서 \"마약류범죄\"란 다음 각 호의 죄[그 죄와 다른 죄가 「형법」 제40조에 따른 상상적 경합(想像的 競合) 관계에 있는 경우에는 그 다른 죄를 포함한다]를 말한다.\n1. 제6조ㆍ제9조 또는 제10조의 죄\n2. 「마약류관리에 관한 법률」 제58조부터 제61조까지의 죄"⟩

/-- 제2조제3항. 정의 선언. -/
def «정의».«불법수익» : LegalTerm .narcoticsTrafficking :=
  ⟨"불법수익", "제2조제3항", "이 법에서 \"불법수익\"이란 마약류범죄의 범죄행위로 얻은 재산, 그 범죄행위의 보수(報酬)로 얻은 재산이나 「마약류 관리에 관한 법률」 제60조제1항제1호 또는 제61조제1항제1호(미수범을 포함한다)의 죄에 관계된 자금을 말한다."⟩

/-- 제2조제4항. 정의 선언. -/
def «정의».«불법수익에서 유래한 재산» : LegalTerm .narcoticsTrafficking :=
  ⟨"불법수익에서 유래한 재산", "제2조제4항", "이 법에서 \"불법수익에서 유래한 재산\"이란 불법수익의 과실(果實)로서 얻은 재산, 불법수익의 대가(對價)로서 얻은 재산, 이들 재산의 대가로서 얻은 재산, 그 밖에 불법수익의 보유 또는 처분으로 얻은 재산을 말한다."⟩

/-- 제2조제5항. 정의 선언. -/
def «정의».«불법수익등» : LegalTerm .narcoticsTrafficking :=
  ⟨"불법수익등", "제2조제5항", "이 법에서 \"불법수익등\"이란 불법수익, 불법수익에서 유래한 재산 및 그 재산과 그 재산 외의 재산이 합하여진 재산을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조제4항. 제3항 제외사유와 몰수 불능·불필요에 관한 검사 의견이 타당한 경우의 참가신청 기각 재량. -/
abbrev participation (excluded prosecutorViewAccepted granted refusalAllowed : Prop) : Prop :=
  (¬excluded ∧ ¬prosecutorViewAccepted → granted) ∧ (prosecutorViewAccepted → refusalAllowed)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 업으로서 한 불법수입 등 중 ‘10년 이상’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제1항. 업으로서 한 불법수입 등 중 ‘1억원 이하’(원 단위). -/
abbrev amount6p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제6조제2항. 업으로서 한 불법수입 등 중 ‘3년 이상’. -/
abbrev bound6p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제6조제2항. 업으로서 한 불법수입 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount6p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제7조제1항. 불법수익등의 은닉 및 가장 중 ‘7년 이하’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제7조제1항. 불법수익등의 은닉 및 가장 중 ‘3천만원 이하’(원 단위). -/
abbrev amount7p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제7조제3항. 불법수익등의 은닉 및 가장 중 ‘2년 이하’. -/
abbrev bound7p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제7조제3항. 불법수익등의 은닉 및 가장 중 ‘1천만원 이하’(원 단위). -/
abbrev amount7p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제8조. 불법수익등의 수수 중 ‘3년 이하’. -/
abbrev bound8 (years : Nat) : Prop :=
  years ≤ 3

/-- 제8조. 불법수익등의 수수 중 ‘1천만원 이하’(원 단위). -/
abbrev amount8 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제9조제1항. 마약류 물품의 수입 등 중 ‘3년 이상’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제9조제2항. 마약류 물품의 수입 등 중 ‘5년 이하’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제9조제2항. 마약류 물품의 수입 등 중 ‘500만원 이하’(원 단위). -/
abbrev amount9p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제10조. 선동 등 중 ‘3년 이하’. -/
abbrev bound10 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조. 선동 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount10 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제11조. 불법수익등에 대한 미신고 등 중 ‘2년 이하’. -/
abbrev bound11 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조. 불법수익등에 대한 미신고 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount11 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제13조제3항. 불법수익등의 몰수 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare18p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제18조제2항. 양벌규정 중 ‘1억원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제18조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare18p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제24조제1항. 참가 절차 중 ‘14일 이내’. -/
abbrev bound24p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제24조제3항. 참가 절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조. 몰수재판의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제2항. 몰수보전명령의 실효 중 ‘30일 이내’. -/
abbrev bound43p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제50조제1항. 그 밖의 절차와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제2항. 그 밖의 절차와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제3항. 그 밖의 절차와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제4항. 그 밖의 절차와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제5항. 그 밖의 절차와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제6항. 그 밖의 절차와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조제1항. 공조의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제73조제1항. 공소 제기 전의 보전기간 중 ‘45일 이내’. -/
abbrev bound73p1 (days : Nat) : Prop :=
  days ≤ 45

end KoreanLaw.NarcoticsTrafficking
