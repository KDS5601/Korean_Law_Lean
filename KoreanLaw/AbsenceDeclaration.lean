import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부재선고에 관한 특별조치법 -/

namespace KoreanLaw.AbsenceDeclaration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«잔류자» : LegalTerm .absenceDeclaration :=
  ⟨"잔류자", "제2조", "이 법에서 “잔류자”란 가족관계등록부에 군사분계선 이북 지역에 거주하는 것으로 표시된 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 부재선고를 위한 공시최고와 최단기간. -/
abbrev publicNotice (made : Prop) (months : Nat) : Prop :=
  made ∧ 1 ≤ months

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 부재선고의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 공시최고 중 ‘1개월 이상’. -/
abbrev bound8p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제15조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조. 벌칙 중 ‘1년 이상’. -/
abbrev bound15 (years : Nat) : Prop :=
  years ≥ 1

end KoreanLaw.AbsenceDeclaration
