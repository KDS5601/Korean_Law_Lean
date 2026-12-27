import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 우체국예금ㆍ보험에 관한 법률 -/

namespace KoreanLaw.PostalSavings

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«우체국예금» : LegalTerm .postalSavings :=
  ⟨"우체국예금", "제2조제1호", "“우체국예금”이란 이 법에 따라 체신관서에서 취급하는 예금을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«예금통장» : LegalTerm .postalSavings :=
  ⟨"예금통장", "제2조제2호", "“예금통장”이란 우체국예금의 예입(預入)과 지급 사실을 증명하기 위하여 체신관서에서 발행하는 통장을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«예금증서» : LegalTerm .postalSavings :=
  ⟨"예금증서", "제2조제3호", "“예금증서”란 우체국예금의 예입과 지급 사실을 증명하기 위하여 체신관서에서 발행하는 증서를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«우체국보험» : LegalTerm .postalSavings :=
  ⟨"우체국보험", "제2조제4호", "“우체국보험”이란 이 법에 따라 체신관서에서 피보험자의 생명ㆍ신체의 상해(傷害)를 보험사고로 하여 취급하는 보험을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보험계약» : LegalTerm .postalSavings :=
  ⟨"보험계약", "제2조제5호", "“보험계약”이란 보험계약자가 보험료를 납입하고 보험사고가 발생하였을 경우 체신관서가 보험금을 지급할 것을 내용으로 하는 계약을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«보험사고» : LegalTerm .postalSavings :=
  ⟨"보험사고", "제2조제6호", "“보험사고”란 보험계약상 체신관서가 보험수익자에게 보험금이나 그 밖의 급여를 지급할 의무를 발생하게 하는 피보험자의 생명ㆍ신체에 관한 불확정한 사고를 말한다."⟩

/-- 제51조제1항. 설치 선언. -/
def «설치».«우체국예금ㆍ보험분쟁조정위원회» : Institution .postalSavings :=
  ⟨"우체국예금ㆍ보험분쟁조정위원회", "제51조제1항", .required, "우체국예금ㆍ보험 이해관계인 사이에 발생하는 예금계약, 예금지급, 보험모집, 보험계약 및 보험금지급 등 우체국예금ㆍ보험 관련 분쟁으로서 대통령령으로 정하는 분쟁을 조정하기 위하여 과학기술정보통신부장관 소속으로 우체국예금ㆍ보험분쟁조정위원회(이하 “분쟁조정위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조제2항. 제1항 최고 후 2개월 경과 시 예금지급청구권 소멸 요건. -/
abbrev lapse (twoMonthsPassed paymentClaim dispositionRequest : Prop) : Prop :=
  twoMonthsPassed ∧ ¬paymentClaim ∧ ¬dispositionRequest

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조의2. 주민등록전산정보자료의 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의2. 주민등록전산정보자료의 이용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제1항. 예금통장 등의 재발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조. 손해에 대한 면책 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제2항. 보험계약의 해지 중 ‘1개월 이내’. -/
abbrev bound35p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제35조제2항. 보험계약의 해지 중 ‘5년 이내’. -/
abbrev bound35p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조제1항. 보험계약의 무효 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제2항. 보험계약 효력의 상실 중 ‘1개월 이내’. -/
abbrev bound37p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제43조. 체신관서의 면책 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제1호. 체신관서의 면책 중 ‘2년 이내’. -/
abbrev bound43i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제45조의2제2항. 실손의료보험계약의 보험금 청구를 위한 서류 전송 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation45s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제51조제2항. 우체국예금ㆍ보험분쟁조정위원회의 설치 및 구성 중 ‘15명 이내’. -/
abbrev bound51p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제51조제3항. 우체국예금ㆍ보험분쟁조정위원회의 설치 및 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조제3항제1호. 우체국예금ㆍ보험분쟁조정위원회의 설치 및 구성 중 ‘10년 이상’. -/
abbrev bound51p3i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제52조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조. 위원의 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제3항. 분쟁조정 절차 중 ‘60일 이내’. -/
abbrev bound54p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제57조. 벌칙 중 ‘3년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.PostalSavings
