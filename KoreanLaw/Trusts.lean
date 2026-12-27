import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 신탁법 -/

namespace KoreanLaw.Trusts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«신탁» : LegalTerm .trusts :=
  ⟨"신탁", "제2조", "이 법에서 \"신탁\"이란 신탁을 설정하는 자(이하 \"위탁자\"라 한다)와 신탁을 인수하는 자(이하 \"수탁자\"라 한다) 간의 신임관계에 기하여 위탁자가 수탁자에게 특정의 재산(영업이나 저작재산권의 일부를 포함한다)을 이전하거나 담보권의 설정 또는 그 밖의 처분을 하고 수탁자로 하여금 일정한 자(이하 \"수익자\"라 한다)의 이익 또는 특정의 목적을 위하여 그 재산의 관리, 처분, 운용, 개발, 그 밖에 신탁 목적의 달성을 위하여 필요한 행위를 하게 하는 법률관계를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제5항. 수탁자가 타인에게 다시 신탁을 설정할 수 있는 일반 요건. 신탁행위에 다른 정함이 없는 경우. -/
abbrev furtherTrust (neededForPurpose beneficiaryConsent : Prop) : Prop :=
  neededForPurpose ∧ beneficiaryConsent

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 신탁의 설정 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 수탁자의 임무 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 필수적 신탁재산관리인의 선임 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 신탁재산관리인의 공고, 등기 또는 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제2항. 이익에 반하는 행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제2항. 장부 등 서류의 작성ㆍ보존 및 비치 의무 중 ‘매년’의 주기. -/
abbrev annual39p2 (years : Nat) : Prop :=
  years = 1

/-- 제59조제1항. 유언대용신탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조제1항. 수익권 양도의 대항요건과 수탁자의 항변 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제69조제2항. 신탁관리인의 임무 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조제2항. 수익자집회의 결의 중 ‘3분의 2 이상’. -/
abbrev ratio74p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제85조제6항. 수익증권 발행 시 권리행사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제87조제1항. 신탁사채 중 각 호의 결합(모두). -/
abbrev allItems87p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제89조제1항. 반대수익자의 수익권매수청구권 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제92조제1항. 합병계획서의 공고 및 채권자보호 중 ‘1개월 이상’. -/
abbrev bound92p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제96조제1항. 분할계획서 등의 공고 및 채권자보호 중 ‘1개월 이상’. -/
abbrev bound96p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제98조. 신탁의 종료사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem98 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제117조제2항. 회계서류 작성의무 중 각 호의 결합(모두). -/
abbrev allItems117p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제118조제1항. 수탁자의 제3자에 대한 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem118p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제134조제1항. 채권자의 보호 중 ‘2개월 이상’. -/
abbrev bound134p1 (months : Nat) : Prop :=
  months ≥ 2

/-- 제140조. 신탁사채권자집회의 대표자 등의 특별배임죄 중 ‘7년 이하’. -/
abbrev bound140 (years : Nat) : Prop :=
  years ≤ 7

/-- 제140조. 신탁사채권자집회의 대표자 등의 특별배임죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount140 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제142조제1항. 부실문서행사죄 중 ‘5년 이하’. -/
abbrev bound142p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제143조제1항. 권리행사방해 등에 관한 증뢰ㆍ수뢰죄 중 ‘1년 이하’. -/
abbrev bound143p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제143조제1항. 권리행사방해 등에 관한 증뢰ㆍ수뢰죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount143p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제146조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount146p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제146조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount146p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제146조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem146p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제146조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount146p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Trusts
