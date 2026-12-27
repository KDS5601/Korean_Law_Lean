import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 개인금융채권의 관리 및 개인금융채무자의 보호에 관한 법률 -/

namespace KoreanLaw.PersonalDebtors

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«개인금융채권» : LegalTerm .personalDebtors :=
  ⟨"개인금융채권", "제2조제1호", "\"개인금융채권\"이란 채권금융회사등이 다음 각 목의 행위를 원인으로 보유하게 된 개인금융채무자에 대한 금전채권을 말한다.\n가. 금전의 대부\n나. 대위변제\n다. 가목 또는 나목의 행위로 발생한 채권의 양수\n라. 그 밖에 어음할인 등 대통령령으로 정하는 행위"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«채권금융회사등» : LegalTerm .personalDebtors :=
  ⟨"채권금융회사등", "제2조제2호", "\"채권금융회사등\"이란 개인금융채권을 보유하고 있는 다음 각 목의 자를 말한다.\n가. 「은행법」 등 대통령령으로 정하는 법률에 따라 인가ㆍ허가ㆍ등록ㆍ승인 등을 받아 금전의 대부를 업(業)으로 하는 자\n나. 「공공기관의 운영에 관한 법률」에 따른 공공기관 중 개인금융채권을 보유할 수 있는 기관으로서 대통령령으로 정하는 기관\n다. 그 밖에 이 법 또는 다른 법률에 따라 개인금융채권을 보유할 수 있는 자로서 대통령령으로 정하는 자"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«개인금융채무자» : LegalTerm .personalDebtors :=
  ⟨"개인금융채무자", "제2조제3호", "\"개인금융채무자\"란 제1호 각 목의 행위를 원인으로 채권금융회사등에 채무를 변제할 의무가 있는 사람(보증인 및 채무인수인을 포함한다)을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«추심» : LegalTerm .personalDebtors :=
  ⟨"추심", "제2조제4호", "\"추심\"이란 변제하기로 약정한 날까지 채무를 변제하지 아니한 개인금융채무자를 대상으로 소재 파악, 재산 조사, 변제 촉구 또는 변제금 수령 등 채권의 만족을 얻기 위하여 하는 모든 행위를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«채권추심자» : LegalTerm .personalDebtors :=
  ⟨"채권추심자", "제2조제5호", "\"채권추심자\"란 개인금융채권을 추심하는 자로서 다음 각 목의 자를 말한다.\n가. 채권금융회사등\n나. 「신용정보의 이용 및 보호에 관한 법률」 제2조제10호의2에 따른 채권추심회사(이하 \"채권추심회사\"라 한다)\n다. 「신용정보의 이용 및 보호에 관한 법률」 제27조제2항제2호에 따른 위임직채권추심인(이하 \"위임직채권추심인\"이라 한다)\n라. 「대부업 등의 등록 및 금융이용자 보호에 관한 법률」 제2조제1호에 따른 대부채권매입추심을 업으로 하는 자로서 같은 법 제3조에 따른 대부업의 등록을 한 자(이하 \"대부채권매입추심업자\"라 한다)\n마. 그 밖에 다른 법률에 따라 개인금융채권을 추심할 수 있는 자로서 대통령령으로 정하는 자"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«채무조정» : LegalTerm .personalDebtors :=
  ⟨"채무조정", "제2조제6호", "\"채무조정\"이란 채권금융회사등이 보유한 개인금융채권에 대하여 다음 각 목의 방법으로 그 채무의 내용을 변경하는 것을 말한다.\n가. 원리금 감면 또는 이자율 조정\n나. 새로운 대출을 통한 기존 채무의 변제\n다. 분할 변제\n라. 변제기간 연장\n마. 그 밖에 채무의 내용을 변경하는 것으로서 금융위원회가 정하여 고시하는 방법"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 적용범위 중 ‘5천만원 이상’(원 단위). -/
abbrev amount3p2 (won : Nat) : Prop :=
  won ≥ 50000000

/-- 제3조제3항. 적용범위 중 ‘3천만원 이상’(원 단위). -/
abbrev amount3p3 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제6조제3항. 기한의 이익 상실 예정의 통지 중 ‘2회 이상’. -/
abbrev bound6p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제8조제2항. 주택 경매 예정의 통지 중 ‘1개월 이상’. -/
abbrev bound8p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제8조제5항. 주택 경매 예정의 통지 중 ‘2회 이상’. -/
abbrev bound8p5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제11조제3항. 양도 예정의 통지 중 ‘2회 이상’. -/
abbrev bound11p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제12조제1항. 양수인에 대한 평가 중 ‘1개월 이상’. -/
abbrev bound12p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제13조제2항. 채권양도내부기준 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제14조제1호. 추심의 제한 중 ‘2회 이상’. -/
abbrev bound14i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제17조. 추심연락의 유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 채권추심내부기준 중 각 호의 결합(모두). -/
abbrev allItems20p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제21조제2항. 채권추심회사의 이용자보호기준 및 보호감시인 중 ‘1명 이상’. -/
abbrev bound21p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제21조제3항. 채권추심회사의 이용자보호기준 및 보호감시인 중 각 호의 결합(모두). -/
abbrev allItems21p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제22조제2항. 대부채권매입추심업자의 이용자보호기준 및 보호감시인 중 ‘1명 이상’. -/
abbrev bound22p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제23조제1항. 등록취소 등에 따른 추심의 종결 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제3항. 등록취소 등에 따른 추심의 종결 중 ‘6개월 이내’. -/
abbrev bound23p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제1항. 담보조달비율 중 ‘100분의 75 이하’. -/
abbrev ratio24p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 75 * base

/-- 제28조. 추심 위탁 계약서 중 각 호의 결합(모두). -/
abbrev allItems28 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제34조제2항. 채무조정내부기준 중 각 호의 결합(모두). -/
abbrev allItems34p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제35조제1항제1호. 채무조정의 요청 중 ‘1개월 이상’. -/
abbrev bound35p1i1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제36조제1항제2호. 채무조정의 거절 중 ‘3회 이상’. -/
abbrev bound36p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제41조제4항. 감독ㆍ검사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation41p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조제2항. 채권금융회사등에 대한 조치 등 중 ‘6개월 이내’. -/
abbrev bound42p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제4항. 채권금융회사등에 대한 조치 등 중 ‘6개월 이내’. -/
abbrev bound42p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조제1항. 법정손해배상의 청구 중 ‘300만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제45조제1항. 손해배상의 보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조. 행정처분 등의 공표 중 ‘5년 이내’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조. 벌칙 중 ‘5년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조. 벌칙 중 ‘3년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제52조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제52조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제52조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제52조제3항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount52p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제52조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p4 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.PersonalDebtors
