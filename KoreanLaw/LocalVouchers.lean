import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역사랑상품권 이용 활성화에 관한 법률 -/

namespace KoreanLaw.LocalVouchers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지역사랑상품권» : LegalTerm .localVouchers :=
  ⟨"지역사랑상품권", "제2조제1호", "\"지역사랑상품권\"이란 지역상품권, 지역화폐 등 그 명칭 또는 형태와 관계없이 지방자치단체의 장이 일정한 금액이나 물품 또는 용역의 수량을 기재(전자적 또는 자기적 방법에 의한 기록을 포함한다. 이하 같다)하여 증표를 발행ㆍ판매하고, 그 소지자가 지방자치단체의 장 또는 가맹점(이하 \"상품권발행자등\"이라 한다)에 이를 제시 또는 교부하거나 그 밖의 방법으로 사용함으로써 그 증표에 기재된 내용에 따라 상품권발행자등으로부터 물품 또는 용역을 제공받을 수 있는 유가증권, 「전자금융거래법」 제2조제14호에 따른 선불전자지급수단 및 「여신전문금융업법」 제2조제8호에 따른 선불카드를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«판매대행점» : LegalTerm .localVouchers :=
  ⟨"판매대행점", "제2조제2호", "\"판매대행점\"이란 지방자치단체의 장과 제6조제1항에 따른 협약을 체결하여 지역사랑상품권의 보관ㆍ판매ㆍ환전 등의 업무를 대행하는 「전자금융거래법」 제2조제3호에 따른 금융회사와 같은 조 제4호에 따른 전자금융업자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가맹점» : LegalTerm .localVouchers :=
  ⟨"가맹점", "제2조제3호", "\"가맹점\"이란 제7조제1항에 따라 등록한 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 지역사랑상품권을 사용한 거래에 의하여 물품을 판매하거나 용역을 제공하는 자(이하 \"개별가맹점\"이라 한다)\n나. 개별가맹점을 위하여 지역사랑상품권의 환전을 대행하는 자(이하 \"환전대행가맹점\"이라 한다)"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제2항. 발행일부터의 상품권 유효기간을 달리 정할 때 조례 근거와 소지자 권리 보장. -/
abbrev validity (fiveYears ordinance rightsPreserved : Prop) : Prop :=
  fiveYears ∨ (ordinance ∧ rightsPreserved)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제2항. 지역사랑상품권 활성화 기본계획 등 중 각 호의 결합(모두). -/
abbrev allItems3s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제3조의2제3항. 지역사랑상품권 활성화 기본계획 등 중 ‘매년’의 주기. -/
abbrev annual3s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제3조의2제5항. 지역사랑상품권 활성화 기본계획 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조의2제6항. 지역사랑상품권 활성화 기본계획 등 중 ‘매년’의 주기. -/
abbrev annual3s2p6 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 가맹점의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제3항. 가맹점의 등록 중 ‘7일 이내’. -/
abbrev bound7p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제8조제1항. 가맹점 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2항. 가맹점 등록의 취소 중 ‘1년 이내’. -/
abbrev bound8p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제1항. 가맹점의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제3항. 가맹점의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조. 지역사랑상품권의 목적 외 사용금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조. 발행실적 등의 제출 중 ‘1개월 이내’. -/
abbrev bound14 (months : Nat) : Prop :=
  months ≤ 1

/-- 제15조제4항. 지역사랑상품권 활성화 지원 중 ‘매년’의 주기. -/
abbrev annual15p4 (years : Nat) : Prop :=
  years = 1

/-- 제15조의2제1항. 지역사랑상품권 이용 실태조사 중 ‘3년 이내’. -/
abbrev bound15s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조의2제2항. 지역사랑상품권 이용 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제20조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.LocalVouchers
