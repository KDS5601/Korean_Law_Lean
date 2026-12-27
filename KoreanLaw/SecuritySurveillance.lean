import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 보안관찰법 -/

namespace KoreanLaw.SecuritySurveillance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«보안관찰해당범죄» : LegalTerm .securitySurveillance :=
  ⟨"보안관찰해당범죄", "제2조", "이 법에서 “보안관찰해당범죄”라 함은 다음 각호의 1에 해당하는 죄를 말한다.\n1. 형법 제88조ㆍ제89조(第87條의 未遂犯을 제외한다)ㆍ제90조(第87條에 해당하는 罪를 제외한다)ㆍ제92조 내지 제98조ㆍ제100조(第99條의 未遂犯을 제외한다) 및 제101조(第99條에 해당하는 罪를 제외한다)\n2. 군형법 제5조 내지 제8조ㆍ제9조제2항 및 제11조 내지 제16조\n3. 국가보안법 제4조, 제5조(第1項중 第4條第1項第6號에 해당하는 행위를 제외한다), 제6조, 제9조제1항ㆍ제3항(第2項의 未遂犯을 제외한다)ㆍ제4항"⟩

/-- 제3조. 정의 선언. -/
def «정의».«보안관찰처분대상자» : LegalTerm .securitySurveillance :=
  ⟨"보안관찰처분대상자", "제3조", "이 법에서 “보안관찰처분대상자”라 함은 보안관찰해당범죄 또는 이와 경합된 범죄로 금고 이상의 형의 선고를 받고 그 형기합계가 3년 이상인 자로서 형의 전부 또는 일부의 집행을 받은 사실이 있는 자를 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«보안관찰처분심의위원회» : Institution .securitySurveillance :=
  ⟨"보안관찰처분심의위원회", "제12조제1항", .required, "보안관찰처분에 관한 사안을 심의ㆍ의결하기 위하여 법무부에 보안관찰처분심의위원회(이하 “委員會”라 한다)를 둔다."⟩

/-- 제26조제2항. 설치 선언. -/
def «설치».«군보안관찰처분심의위원회» : Institution .securitySurveillance :=
  ⟨"군보안관찰처분심의위원회", "제26조제2항", .required, "군사법원법 제2조제1항 각호의 1에 게기된 자에 대한 보안관찰처분을 심의ㆍ의결하기 위하여 국방부에 군보안관찰처분심의위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제5항. 보안관찰처분심의위원회 위촉위원 임기와 공무원 위원의 면직 시 자격 상실. -/
abbrev committeeTenure (appointed official leftOffice lostSeat : Prop) (years : Nat) : Prop :=
  (appointed → years = 2) ∧ (official ∧ leftOffice → lostSeat)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 보안관찰처분대상자 중 ‘3년 이상’. -/
abbrev bound3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제6조제1항. 보안관찰처분대상자의 신고 중 ‘7일이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제6조제2항. 보안관찰처분대상자의 신고 중 ‘7일이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제12조제10항. 보안관찰처분심의위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes12p10 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제13조제1항. 피청구자의 자료제출등 중 ‘7일 이내’. -/
abbrev bound13p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제1항. 신고사항 중 ‘7일 이내’. -/
abbrev bound18p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제3항. 신고사항 중 ‘7일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제3항. 신고사항 중 ‘7일 이내’. -/
abbrev bound18p3n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제4항. 신고사항 중 ‘10일 이상’. -/
abbrev bound18p4 (days : Nat) : Prop :=
  days ≥ 10

/-- 제23조. 행정소송 중 ‘60일 이내’. -/
abbrev bound23 (days : Nat) : Prop :=
  days ≤ 60

/-- 제23조. 행정소송 중 ‘60일 이내’. -/
abbrev bound23n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제27조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조제2항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제27조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound27p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제3항. 벌칙 중 ‘50만원 이하’(원 단위). -/
abbrev amount27p3 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제27조제4항. 벌칙 중 ‘50만원 이하’(원 단위). -/
abbrev amount27p4 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제27조제5항. 벌칙 중 ‘2년 이하’. -/
abbrev bound27p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조제5항. 벌칙 중 ‘5년 이하’. -/
abbrev bound27p5n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조제6항. 벌칙 중 ‘2년 이하’. -/
abbrev bound27p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조제7항. 벌칙 중 ‘2년 이하’. -/
abbrev bound27p7 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조제7항. 벌칙 중 ‘5년 이하’. -/
abbrev bound27p7n2 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.SecuritySurveillance
