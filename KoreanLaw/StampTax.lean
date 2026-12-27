import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인지세법 -/

namespace KoreanLaw.StampTax

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«증서» : LegalTerm .stampTax :=
  ⟨"증서", "제2조제1호", "“증서”란 재산에 관한 권리의 창설ㆍ이전 또는 변경에 관한 계약서나 그 밖에 이를 증명할 목적으로 작성하는 문서를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«통장» : LegalTerm .stampTax :=
  ⟨"통장", "제2조제2호", "“통장”이란 하나의 문서로서 반복적인 거래 사실을 표시할 수 있도록 철한 문서를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제1조제2항. 공동 작성자의 인지세 연대 납부. -/
abbrev liability (jointDocument jointAndSeveralPayment : Prop) (authors : Nat) : Prop :=
  2 ≤ authors ∧ jointDocument → jointAndSeveralPayment

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제1조제2항. 납세의무 중 ‘2인 이상’. -/
abbrev bound1p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제3조제1항. 과세문서 및 세액 중 ‘7일 이내’. -/
abbrev bound3p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제3조제1항. 과세문서 및 세액 중 ‘1천만원 초과’(원 단위). -/
abbrev amount3p1 (won : Nat) : Prop :=
  won > 10000000

/-- 제3조제1항. 과세문서 및 세액 중 ‘3천만원 이하’(원 단위). -/
abbrev amount3p1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제3조제1항. 과세문서 및 세액 중 ‘3천만원 초과’(원 단위). -/
abbrev amount3p1n3 (won : Nat) : Prop :=
  won > 30000000

/-- 제3조제1항. 과세문서 및 세액 중 ‘5천만원 이하’(원 단위). -/
abbrev amount3p1n4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제3조제1항. 과세문서 및 세액 중 ‘5천만원 초과’(원 단위). -/
abbrev amount3p1n5 (won : Nat) : Prop :=
  won > 50000000

/-- 제3조제1항. 과세문서 및 세액 중 ‘1억원 이하’(원 단위). -/
abbrev amount3p1n6 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제3조제1항. 과세문서 및 세액 중 ‘1억원 초과’(원 단위). -/
abbrev amount3p1n7 (won : Nat) : Prop :=
  won > 100000000

/-- 제3조제1항. 과세문서 및 세액 중 ‘10억원 이하’(원 단위). -/
abbrev amount3p1n8 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제3조제1항. 과세문서 및 세액 중 ‘1만원 초과’(원 단위). -/
abbrev amount3p1n9 (won : Nat) : Prop :=
  won > 10000

/-- 제3조제1항. 과세문서 및 세액 중 ‘5만원 이하’(원 단위). -/
abbrev amount3p1n10 (won : Nat) : Prop :=
  won ≤ 50000

/-- 제3조제1항. 과세문서 및 세액 중 ‘5만원 초과’(원 단위). -/
abbrev amount3p1n11 (won : Nat) : Prop :=
  won > 50000

/-- 제3조제1항. 과세문서 및 세액 중 ‘10만원 이하’(원 단위). -/
abbrev amount3p1n12 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제3조제1항. 과세문서 및 세액 중 ‘5만원 초과’(원 단위). -/
abbrev amount3p1n13 (won : Nat) : Prop :=
  won > 50000

/-- 제3조제1항. 과세문서 및 세액 중 ‘10만원 이하’(원 단위). -/
abbrev amount3p1n14 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제6조제5호. 비과세문서 중 ‘1억원 이하’(원 단위). -/
abbrev amount6i5 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제6조제8호. 비과세문서 중 ‘5천만원 이하’(원 단위). -/
abbrev amount6i8 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.StampTax
