import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 담보부사채신탁법 -/

namespace KoreanLaw.SecuredDebentures

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«신탁업자» : LegalTerm .securedDebentures :=
  ⟨"신탁업자", "제2조", "이 법에서 “신탁업자”란 담보부사채에 관한 신탁업을 하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제26조. 분할 발행 사채의 신탁증서 작성일부터 최종 발행까지의 기한. -/
abbrev finalIssue (multipleTranches : Prop) (monthsFromTrustDeed : Nat) : Prop :=
  multipleTranches → monthsFromTrustDeed ≤ 60

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 사채의 분할 발행 기간 중 ‘5년 이내’. -/
abbrev bound26 (years : Nat) : Prop :=
  years ≤ 5

/-- 제45조제4항. 집회의 의사 중 ‘11배 이상’. -/
abbrev bound45p4 (multiple : Nat) : Prop :=
  multiple ≥ 11

/-- 제50조제2항. 결의무효선언 청구권 중 ‘1개월 이내’. -/
abbrev bound50p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제55조제2항. 결의사항의 위임 중 ‘10분의 1 이상’. -/
abbrev ratio55p2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제84조제1항. 담보물의 검사 중 ‘10분의 1 이상’. -/
abbrev ratio84p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제103조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount103 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제104조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount104 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제105조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제105조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount105p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제105조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제105조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount105p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.SecuredDebentures
