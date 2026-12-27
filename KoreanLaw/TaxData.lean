import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 과세자료의 제출 및 관리에 관한 법률 -/

namespace KoreanLaw.TaxData

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국세» : LegalTerm .taxData :=
  ⟨"국세", "제2조제1호", "“국세”란 「국세기본법」 제2조제1호에 따른 국세를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«과세자료» : LegalTerm .taxData :=
  ⟨"과세자료", "제2조제2호", "“과세자료”란 제4조에 따른 과세자료제출기관이 직무상 작성 또는 취득하여 관리하는 자료로서 국세의 부과ㆍ징수와 납세의 관리에 필요한 자료를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 과세자료제출기관장의 제1항 자료 제출 시 접수·작성 목록 동시 제출. -/
abbrev dataList (submitted listAttached : Prop) : Prop :=
  submitted → listAttached

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 과세자료의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조. 벌칙 중 ‘5년 이하’. -/
abbrev bound13 (years : Nat) : Prop :=
  years ≤ 5

/-- 제13조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount13 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제14조. 벌칙 중 ‘3년 이하’. -/
abbrev bound14 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount14 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.TaxData
