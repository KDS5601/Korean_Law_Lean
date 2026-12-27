import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 제품안전기본법 -/

namespace KoreanLaw.ProductSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«제품» : LegalTerm .productSafety :=
  ⟨"제품", "제3조제1호", "\"제품\"이란 소비자가 최종으로 사용하는 물품 또는 그 부분품이나 부속품을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .productSafety :=
  ⟨"사업자", "제3조제2호", "\"사업자\"란 제품을 생산ㆍ조립ㆍ가공(이하 \"제조\"라 한다) 또는 수입ㆍ판매ㆍ대여(이하 \"유통\"이라 한다)하는 자를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«안전성조사» : LegalTerm .productSafety :=
  ⟨"안전성조사", "제3조제3호", "\"안전성조사\"란 제품과 관련된 생명ㆍ신체 또는 재산상 위해를 방지하기 위하여 제품의 제조ㆍ설계 또는 제품상 표시 등의 결함 여부에 관하여 검증ㆍ검사 또는 평가하는 일체의 활동을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«직접구매 해외제품» : LegalTerm .productSafety :=
  ⟨"직접구매 해외제품", "제3조제4호", "\"직접구매 해외제품\"이란 개인이 자가사용을 목적으로 국내에 주소 또는 영업소가 없는 통신판매중개자(「전자상거래 등에서의 소비자보호에 관한 법률」 제20조제1항에 따른 통신판매중개자를 말한다. 이하 같다)가 운영하는 해외의 사이버몰(같은 법 제2조제4호에 따른 사이버몰을 말한다. 이하 같다)에서 직접 구매하는 제품을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«해외통신판매중개자» : LegalTerm .productSafety :=
  ⟨"해외통신판매중개자", "제3조제5호", "\"해외통신판매중개자\"란 국내에 주소 또는 영업소가 없는 통신판매중개자로서 매출액, 소비자 규모 등을 고려하여 대통령령으로 정하는 기준에 해당하는 자를 말한다."⟩

/-- 제7조의2제1항. 설치 선언. -/
def «설치».«제품안전정책협의회» : Institution .productSafety :=
  ⟨"제품안전정책협의회", "제7조의2제1항", .required, "제품안전에 관한 다음 각 호의 사항을 협의하기 위하여 국무총리 소속으로 제품안전정책협의회(이하 이 조에서 \"정책협의회\"라 한다)를 둔다.\n1. 종합계획의 수립ㆍ시행에 관한 사항\n2. 불법ㆍ불량제품의 수입ㆍ유통을 제한하기 위한 관계 부처 간의 협력에 관한 사항\n3. 사전적인 안전관리 또는 사후적인 시장관리 조치가 필요한 제품에 대한 소관부처 조정에 관한 사항\n4. 직접구매 해외제품의 안전관리를 위한 관계 부처 간의 협력 및 조정에 관한 사항\n5. 그 밖에 제품안전에 관한 중요한 사항으로 위원장이 회의에 부치는 사항"⟩

/-- 제7조의2제4항. 설치 선언. -/
def «설치».«실무협의회» : Institution .productSafety :=
  ⟨"실무협의회", "제7조의2제4항", .required, "정책협의회의 효율적인 운영을 위하여 정책협의회에 실무협의회를 둔다."⟩

/-- 제21조의2제1항. 설치 선언. -/
def «설치».«한국제품안전관리원» : Institution .productSafety :=
  ⟨"한국제품안전관리원", "제21조의2제1항", .required, "산업통상부장관은 제품의 안전관리 업무를 효율적이고 체계적으로 수행하기 위하여 한국제품안전관리원(이하 \"관리원\"이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가 등의 책무. -/
abbrev policy (state localGov safetyPolicyAdopted implemented : Prop) : Prop :=
  (state ∨ localGov) → safetyPolicyAdopted ∧ implemented

/-- 제5조. 국민의 권리. -/
abbrev rights (citizen policyParticipationRight safeProductUseRight : Prop) : Prop :=
  citizen → policyParticipationRight ∧ safeProductUseRight

/-- 제7조제1항. 제품안전관리에 관한 종합계획의 수립 등 중 수치 기준 ‘3년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 3

/-- 제7조제2항. 제품안전관리에 관한 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제9조제1항. 안전성조사 등 중 각 호의 결합(어느 하나). -/
abbrev items9p1 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조의2제1항. 소비자의 안전성조사 요청 중 각 호의 결합(어느 하나). -/
abbrev items9s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2제2항. 소비자의 안전성조사 요청 중 수치 기준 ‘120일 이내’. -/
abbrev bound9s2p2 (days : Nat) : Prop := days ≤ 120

/-- 제9조의3제4항. 수입제품의 안전성조사 등 중 각 호의 결합(어느 하나). -/
abbrev items9s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의2제1항. 직접구매 해외제품 정보 등의 삭제등의 권고 등 중 각 호의 결합(어느 하나). -/
abbrev items10s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 제품의 수거등의 명령 등 중 각 호의 결합(어느 하나). -/
abbrev items11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 권고 등의 해제 신청 등 중 수치 기준 ‘30일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop := days ≤ 30

/-- 제12조제2항. 권고 등의 해제 신청 등 중 수치 기준 ‘30일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop := days ≤ 30

/-- 제13조제3항. 사업자의 제품 수거등의 의무 등 중 각 호의 결합(어느 하나). -/
abbrev items13p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제1항. 사업자의 보고의무 중 각 호의 결합(어느 하나). -/
abbrev items13s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조의3제2항. 사업자의 사고조사 중 수치 기준 ‘7일 이내’. -/
abbrev bound13s3p2 (days : Nat) : Prop := days ≤ 7

/-- 제23조제1항. 비밀유지의 의무 등 중 각 호의 결합(어느 하나). -/
abbrev items23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의3. 규제의 재검토 중 수치 기준 ‘3년마다’. -/
abbrev bound25s3 (years : Nat) : Prop := years = 3

/-- 제26조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items26p1 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제26조제1항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound26p1_1 (years : Nat) : Prop := years ≤ 3

/-- 제26조제1항. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound26p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제26조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items26p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound26p2_1 (years : Nat) : Prop := years ≤ 2

/-- 제26조제2항. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound26p2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제26조제3항. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound26p3_1 (years : Nat) : Prop := years ≤ 1

/-- 제26조제3항. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound26p3_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items27p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 과태료 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound27p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제27조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items27p2 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제27조제2항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound27p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

end KoreanLaw.ProductSafety
