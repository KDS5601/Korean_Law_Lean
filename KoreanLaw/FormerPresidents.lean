import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전직대통령 예우에 관한 법률 -/

namespace KoreanLaw.FormerPresidents

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«전직대통령» : LegalTerm .formerPresidents :=
  ⟨"전직대통령", "제2조", "이 법에서 \"전직대통령\"이란 헌법에서 정하는 바에 따라 대통령으로 선출되어 재직하였던 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 전직대통령 본인과 서거 후 배우자가 둘 수 있는 인원. -/
abbrev staff (survivingSpouse : Bool) (secretaries drivers : Nat) : Prop :=
  secretaries ≤ (if survivingSpouse then 1 else 3) ∧ drivers ≤ 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 유족에 대한 연금 중 ‘30세 미만’. -/
abbrev bound5p2 (age : Nat) : Prop :=
  age < 30

/-- 제5조제2항. 유족에 대한 연금 중 ‘30세 이상’. -/
abbrev bound5p2n2 (age : Nat) : Prop :=
  age ≥ 30

/-- 제7조제2항. 권리의 정지 및 제외 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.FormerPresidents
