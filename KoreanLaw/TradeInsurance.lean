import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 무역보험법 -/

namespace KoreanLaw.TradeInsurance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«무역» : LegalTerm .tradeInsurance :=
  ⟨"무역", "제2조제1호", "“무역”이란 「대외무역법」 제2조제1호에 따른 수출과 수입을 말한다. 다만, 수입은 국민경제에 중요한 자원 및 물품의 수입에 한한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«그 밖의 대외거래» : LegalTerm .tradeInsurance :=
  ⟨"그 밖의 대외거래", "제2조제2호", "“그 밖의 대외거래”란 다음 각 목의 어느 하나에 해당하는 거래를 말한다.\n가. 해외 투자\n나. 해외자원 확보를 위한 거래\n다. 무역보험ㆍ수출신용보증 등을 통하여 수출기반의 조성, 외화획득의 효과나 그 밖의 무역증진이 예상되는 거래로서 제37조에 따른 한국무역보험공사(이하 “공사”라 한다)가 인정한 거래"⟩

/-- 제37조. 설치 선언. -/
def «설치».«한국무역보험공사» : Institution .tradeInsurance :=
  ⟨"한국무역보험공사", "제37조", .required, "이 법에 따른 무역보험사업을 하기 위하여 한국무역보험공사를 설립한다."⟩

/-- 제43조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .tradeInsurance :=
  ⟨"운영위원회", "제43조제1항", .required, "공사에 운영위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조의2제4항. 채권의 상환일부터 원금·이자 소멸시효 구분. -/
abbrev bondLimitation (principal : Prop) (yearsFromRepayment : Nat) : Prop :=
  (principal → yearsFromRepayment = 5) ∧ (¬principal → yearsFromRepayment = 2)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 계약체결 한도 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제3항. 계약체결 한도 중 ‘매년’의 주기. -/
abbrev annual8p3 (years : Nat) : Prop :=
  years = 1

/-- 제8조의3. 중소ㆍ중견기업의 우대 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제1항. 임원 중 ‘13명 이내’. -/
abbrev bound44p1 (people : Nat) : Prop :=
  people ≤ 13

/-- 제47조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조. 임원의 신분 보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio49p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제57조제1항. 이의신청 중 ‘1개월 이내’. -/
abbrev bound57p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제57조제1항. 이의신청 중 ‘3개월 이내’. -/
abbrev bound57p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제57조제2항. 이의신청 중 ‘1개월 이내’. -/
abbrev bound57p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제58조제4항. 자료제공 및 조사의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation58p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제60조제3항. 보고 및 검사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation60p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제61조. 벌칙 중 ‘2년 이하’. -/
abbrev bound61 (years : Nat) : Prop :=
  years ≤ 2

/-- 제61조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount61 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제62조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount62p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제62조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount62p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.TradeInsurance
