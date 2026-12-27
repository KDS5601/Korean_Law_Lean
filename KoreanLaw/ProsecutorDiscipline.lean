import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 검사징계법 -/

namespace KoreanLaw.ProsecutorDiscipline

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제4조제1항. 설치 선언. -/
def «설치».«검사 징계위원회» : Institution .prosecutorDiscipline :=
  ⟨"검사 징계위원회", "제4조제1항", .required, "징계 사건을 심의하기 위하여 법무부에 검사 징계위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제4항. 제2항제3호부터 제5호 위원의 임기ㆍ연임과 후임자 위촉 전 계속 직무. -/
abbrev appointedTerm (years renewals : Nat) (expired successor continues : Prop) : Prop :=
  years = 1 ∧ renewals ≤ 2 ∧ (expired ∧ ¬successor → continues)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 징계 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제3항. 징계의 종류 중 ‘1개월 이상 6개월 이하’. -/
abbrev bound3p3 (months : Nat) : Prop :=
  months ≥ 1 ∧ months ≤ 6

/-- 제3조제4항. 징계의 종류 중 ‘1개월 이상’. -/
abbrev bound3p4 (months : Nat) : Prop :=
  months ≥ 1

/-- 제3조제4항. 징계의 종류 중 ‘1년 이하’. -/
abbrev bound3p4n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제3조제4항. 징계의 종류 중 ‘3분의 1 이하’. -/
abbrev ratio3p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 1 * base

/-- 제5조제2항. 위원장의 직무와 위원의 임기 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조제2항제5호. 위원장의 직무와 위원의 임기 등 중 ‘1명 이상’. -/
abbrev bound5p2i5 (people : Nat) : Prop :=
  people ≥ 1

/-- 제7조의3제1항. 재징계 등의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의3제2항. 재징계 등의 청구 중 ‘3개월 이내’. -/
abbrev bound7s3p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조제4항. 제척ㆍ기피ㆍ회피 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes17p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제25조제2항. 징계등 사유의 시효 중 ‘1개월 미만’. -/
abbrev bound25p2 (months : Nat) : Prop :=
  months < 1

end KoreanLaw.ProsecutorDiscipline
