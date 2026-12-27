import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제선박등록법 -/

namespace KoreanLaw.InternationalShips

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국제선박» : LegalTerm .internationalShips :=
  ⟨"국제선박", "제2조제1호", "“국제선박”이란 국제항행(國際航行)을 하는 상선(商船)으로서 제4조에 따라 국제선박등록부에 등록된 선박을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«선원» : LegalTerm .internationalShips :=
  ⟨"선원", "제2조제2호", "“선원”이란 임금을 받을 목적으로 국제선박에서 근로하기 위하여 고용된 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«외항운송사업자» : LegalTerm .internationalShips :=
  ⟨"외항운송사업자", "제2조제3호", "“외항운송사업자”란 「해운법」 제4조제1항에 따라 외항 정기 여객운송사업 또는 외항 부정기 여객운송사업의 면허를 받은 자와 같은 법 제24조제2항에 따라 외항 정기 화물운송사업 또는 외항 부정기 화물운송사업을 등록한 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 선박소유자 등의 단체협약 체결일부터 신고. -/
abbrev agreement (signed reportedToMinister : Prop) (days : Nat) : Prop :=
  signed → reportedToMinister ∧ days ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 등록대상 선박 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조제3항. 등록절차 중 ‘1개월 이내’. -/
abbrev bound4p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제6조제3항. 외국인선원의 근로계약 등 중 ‘15일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제10조제1항. 등록의 말소 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항제3호. 등록의 말소 중 ‘3개월 이상’. -/
abbrev bound10p1i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제10조제2항. 등록의 말소 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 등록의 말소 중 ‘1개월 이내’. -/
abbrev bound10p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제12조제3항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount12p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제13조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.InternationalShips
