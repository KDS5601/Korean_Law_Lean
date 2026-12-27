import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인터넷전문은행 설립 및 운영에 관한 특례법 -/

namespace KoreanLaw.OnlineBanks

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«인터넷전문은행» : LegalTerm .onlineBanks :=
  ⟨"인터넷전문은행", "제2조", "이 법에서 \"인터넷전문은행\"이란 은행업을 주로 전자금융거래(「전자금융거래법」 제2조제1호에 따른 거래를 말한다. 이하 같다)의 방법으로 영위하는 은행을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제4항. 제1항 단서에 따른 신용공여일부터 해소기한과 금융위원회의 연장. -/
abbrev resolution (withinYear unavoidableByDecree extended metExtension : Prop) : Prop :=
  withinYear ∨ (unavoidableByDecree ∧ extended ∧ metExtension)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 최저자본금의 특례 중 ‘250억원 이상’(원 단위). -/
abbrev amount4p1 (won : Nat) : Prop :=
  won ≥ 25000000000

/-- 제5조제1항. 비금융주력자의 주식보유한도 특례 중 ‘100분의 34 이내’. -/
abbrev ratio5p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 34 * base

/-- 제7조제3항. 동일차주 등에 대한 신용공여한도 중 ‘1년 이내’. -/
abbrev bound7p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조제4항. 대주주에 대한 신용공여 금지 중 ‘1년 이내’. -/
abbrev bound8p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제2항. 대주주가 발행한 지분증권의 취득금지 중 ‘1년 이내’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조. 대주주의 부당한 영향력 행사의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조제1항. 인터넷전문은행에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제2항. 인터넷전문은행에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제2항. 인터넷전문은행에 대한 제재 중 ‘6개월 이내’. -/
abbrev bound13p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조제1호. 과징금 중 ‘100분의 5 이하’. -/
abbrev ratio20i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 5 * base

/-- 제20조제2호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio20i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제21조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제21조제1항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제21조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제21조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제21조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound21p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount21p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제22조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare22 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 100000000

end KoreanLaw.OnlineBanks
