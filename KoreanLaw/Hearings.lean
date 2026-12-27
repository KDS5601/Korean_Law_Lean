import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인사청문회법 -/

namespace KoreanLaw.Hearings

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공직후보자» : LegalTerm .hearings :=
  ⟨"공직후보자", "제2조제1호", "“공직후보자”라 함은 국회법 제46조의3제1항의 규정에 의하여 임명을 위하여 동의요청된 자, 선출을 위하여 추천된 자, 대통령당선인으로부터 국무총리후보자로 인사청문이 요청된 자와 동법 제65조의2제2항의 규정에 의하여 다른 법률에서 대통령ㆍ대통령당선인 또는 대법원장으로부터 국회에 인사청문이 요청된 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«임명동의안등» : LegalTerm .hearings :=
  ⟨"임명동의안등", "제2조제2호", "“임명동의안등”이라 함은 국회법 제46조의3제1항의 규정에 의한 임명동의안, 선출안, 대통령당선인으로부터 요청된 국무총리후보자에 대한 인사청문요청안과 동법 제65조의2제2항의 규정에 의하여 다른 법률에서 국회의 인사청문을 거치도록 한 공직후보자에 대한 인사청문요청안을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제2항. 자료제출 요구를 받은 날부터 별도 기한이 없을 때의 제출기한. -/
abbrev submission (specialDeadline : Prop) (days : Nat) : Prop :=
  ¬specialDeadline → days ≤ 5

/-- 제12조제3항. 기한 내 자료를 내지 못한 요구 대상 기관의 사유서 제출과 위원회의 첨부. -/
abbrev lateSubmission (onTime reasonsFiled attached : Prop) : Prop :=
  ¬onTime → reasonsFiled ∧ attached

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 인사청문특별위원회 중 ‘2일 이내’. -/
abbrev bound3p3 (days : Nat) : Prop :=
  days ≤ 2

/-- 제6조제2항. 임명동의안등의 회부등 중 ‘20일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제6조제3항. 임명동의안등의 회부등 중 ‘10일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제9조제1항. 위원회의 활동기간등 중 ‘15일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제9조제1항. 위원회의 활동기간등 중 ‘3일이내’. -/
abbrev bound9p1n2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제9조제2항. 위원회의 활동기간등 중 ‘3일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제12조제1항. 자료제출요구 중 ‘3분의 1 이상’. -/
abbrev ratio12p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제12조제2항. 자료제출요구 중 ‘5일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 5

end KoreanLaw.Hearings
