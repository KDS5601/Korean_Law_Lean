import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 우체국창구업무의 위탁에 관한 법률 -/

namespace KoreanLaw.PostalAgencies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«우체국창구업무» : LegalTerm .postalAgencies :=
  ⟨"우체국창구업무", "제2조", "이 법에서 \"우체국창구업무\"란 우체국에서 취급하는 다음 각호의 업무를 말한다.\n1. 우표류(우표, 우편요금을 표시하는 증표와 우표책, 우편물의 특수취급에 필요한 봉투 및 국제반신우표권을 말한다. 이하 같다)의 판매 및 우편물의 접수\n2. 우편환(郵便換)의 발행과 지급 및 우편대체(郵便對替)의 납입과 지급\n3. 우체국예금 및 우체국보험\n4. 그 밖에 대통령령으로 정하는 업무"⟩

/-- 제9조제1항. 정의 선언. -/
def «정의».«위탁업무의 종사자» : LegalTerm .postalAgencies :=
  ⟨"위탁업무의 종사자", "제9조제1항", "\"위탁업무의 종사자\"란 다음 각 호의 사람을 말한다.\n1. 수탁자가 법인인 경우에는 그 법인의 임원 또는 직원으로 위탁업무에 종사하는 사람\n2. 수탁자가 개인인 경우에는 해당 수탁자 또는 그가 지정하여 위탁업무에 종사하는 사람"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제4항. 위탁계약 기간과 필요 시 갱신기간. -/
abbrev contract (renewable necessary renewal : Prop) (years renewalYears : Nat) : Prop :=
  (years = 3 ∧ renewable) ∧ (necessary ∧ renewal → renewalYears ≤ 3)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 위탁계약의 체결 중 ‘2명 이상’. -/
abbrev bound4p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제4조제4항. 위탁계약의 체결 중 ‘3년 이내’. -/
abbrev bound4p4 (years : Nat) : Prop :=
  years ≤ 3

end KoreanLaw.PostalAgencies
