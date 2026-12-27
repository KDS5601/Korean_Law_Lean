import KoreanLaw.Core

/-! 벌금 등 임시조치법 -/

namespace KoreanLaw.TemporaryFines

/-- 제3조. 벌금 다액이 10만원 미만일 때의 조정. -/
abbrev fineCeiling (calculated ceiling : Nat) : Prop :=
  calculated < 100000 → ceiling = 100000

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 벌금의 액수에 관한 특례 중 ‘10만원 미만’(원 단위). -/
abbrev amount3 (won : Nat) : Prop :=
  won < 100000

end KoreanLaw.TemporaryFines
