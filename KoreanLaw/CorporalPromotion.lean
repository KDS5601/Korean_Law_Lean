import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 30개월 이상 복무한 상등병 만기전역자의 특별진급을 위한 특별법 -/

namespace KoreanLaw.CorporalPromotion

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«상등병 만기전역자» : LegalTerm .corporalPromotion :=
  ⟨"상등병 만기전역자", "제2조제1호", "“상등병 만기전역자”란 2001년 3월 31일까지 현역병으로 입영하여 30개월 이상의 현역 복무기간을 마치고 전역 당시 계급이 상등병인 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«특별진급» : LegalTerm .corporalPromotion :=
  ⟨"특별진급", "제2조제2호", "“특별진급”이란 이 법에 따라 상등병 만기전역자의 계급을 병장으로 진급시키는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유족» : LegalTerm .corporalPromotion :=
  ⟨"유족", "제2조제3호", "“유족”이란 사망한 상등병 만기전역자의 배우자(사실상 혼인관계에 있는 자를 포함한다), 직계비속, 직계존속 또는 형제자매 등 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«복무 기관장» : LegalTerm .corporalPromotion :=
  ⟨"복무 기관장", "제2조제4호", "“복무 기관장”이란 상등병 만기전역자가 복무한 각군 참모총장, 해병대사령관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 신청 접수일부터 결정 기한과 필요한 경우의 연장. -/
abbrev promotionDecision (decided necessary : Prop) (elapsedDays extensionDays : Nat) : Prop :=
  (decided ∧ elapsedDays ≤ 120 + extensionDays) ∧ (0 < extensionDays → necessary ∧ extensionDays ≤ 30)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제1조. 목적 중 ‘30개월 이상’. -/
abbrev bound1 (months : Nat) : Prop :=
  months ≥ 30

/-- 제2조제1호. ‘상등병 만기전역자’의 정의 중 ‘30개월 이상’. -/
abbrev bound2i1 (months : Nat) : Prop :=
  months ≥ 30

/-- 제7조제3항. 사실조사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 특별진급의 결정 및 통보 중 ‘120일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 120

/-- 제9조제1항. 이의신청 중 ‘60일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제9조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 60

end KoreanLaw.CorporalPromotion
