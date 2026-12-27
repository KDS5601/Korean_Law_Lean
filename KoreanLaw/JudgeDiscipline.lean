import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 법관징계법 -/

namespace KoreanLaw.JudgeDiscipline

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제4조제1항. 설치 선언. -/
def «설치».«법관징계위원회» : Institution .judgeDiscipline :=
  ⟨"법관징계위원회", "제4조제1항", .required, "법관에 대한 징계사건을 심의ㆍ결정하기 위하여 대법원에 법관징계위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제3항. 위원장ㆍ위원ㆍ예비위원 임기. -/
abbrev tenure (chair member alternate : Prop) (years : Nat) : Prop :=
  chair ∨ member ∨ alternate → years = 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 징계처분의 종류 중 ‘1개월 이상’. -/
abbrev bound3p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제3조제2항. 징계처분의 종류 중 ‘1년 이하’. -/
abbrev bound3p2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제3조제3항. 징계처분의 종류 중 ‘1개월 이상’. -/
abbrev bound3p3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제3조제3항. 징계처분의 종류 중 ‘1년 이하’. -/
abbrev bound3p3n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제3조제3항. 징계처분의 종류 중 ‘3분의 1 이하’. -/
abbrev ratio3p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 1 * base

/-- 제7조의2제1항. 징계부가금 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조의3제1항. 재징계등의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의3제2항. 재징계등의 청구 중 ‘3개월 이내’. -/
abbrev bound7s3p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조제2항. 징계등 사유의 시효 중 ‘1개월 미만’. -/
abbrev bound8p2 (months : Nat) : Prop :=
  months < 1

/-- 제8조제3항. 징계등 사유의 시효 중 ‘3개월 미만’. -/
abbrev bound8p3 (months : Nat) : Prop :=
  months < 3

/-- 제8조제3항. 징계등 사유의 시효 중 ‘3개월 이내’. -/
abbrev bound8p3n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제27조제1항. 불복절차 중 ‘14일 이내’. -/
abbrev bound27p1 (days : Nat) : Prop :=
  days ≤ 14

end KoreanLaw.JudgeDiscipline
