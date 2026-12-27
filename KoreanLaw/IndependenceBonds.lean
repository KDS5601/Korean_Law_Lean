import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 독립공채상환에 관한 특별조치법 -/

namespace KoreanLaw.IndependenceBonds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«독립공채» : LegalTerm .independenceBonds :=
  ⟨"독립공채", "제2조", "이 법에서 “독립공채”(獨立公債)란 1919년 이후 조국독립을 위하여 수립된 대한민국 임시정부 명의로 발행된 공채를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제3항. 2000년 12월 31일 신고 기한과 군사분계선 이북·미수교국 거주로 신고할 수 없는 경우의 별도 기간. -/
abbrev reporting (northOfLine noDiplomaticRelations residencePrevents reportedBy2000End decreePeriod
    : Prop) : Prop :=
  ((¬((northOfLine ∨ noDiplomaticRelations) ∧ residencePrevents) → reportedBy2000End) ∧
    ((northOfLine ∨ noDiplomaticRelations) ∧ residencePrevents → decreePeriod))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 벌칙 중 ‘10년 이하’. -/
abbrev bound6 (years : Nat) : Prop :=
  years ≤ 10

/-- 제6조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount6 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.IndependenceBonds
